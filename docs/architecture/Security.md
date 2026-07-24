# Security Architecture

Version: 1.0  
Status: FROZEN  
Date: July 24, 2026

---

## Threat Model

### Assets
1. Transaction history (local device)
2. Biometric/PIN credentials
3. Device ID and JWT tokens
4. Community reports
5. Trust scores

### Threats
1. Unauthorized access to app
2. Data theft from device
3. Network interception (MITM)
4. API abuse
5. Phishing/social engineering

---

## Security Layers

### 1. Authentication

**Biometric (Primary)**:
```dart
final localAuth = LocalAuthentication();

Future<bool> authenticateUser() async {
  try {
    return await localAuth.authenticate(
      localizedReason: 'Authenticate to access SentinelPay',
      options: const AuthenticationOptions(
        stickyAuth: true,
        biometricOnly: false,
      ),
    );
  } catch (e) {
    return false;
  }
}
```

**PIN (Fallback)**:
```dart
class PINAuthService {
  final FlutterSecureStorage storage;

  Future<void> setPIN(String pin) async {
    final hash = sha256.convert(utf8.encode(pin)).toString();
    await storage.write(key: 'pin_hash', value: hash);
  }

  Future<bool> verifyPIN(String pin) async {
    final storedHash = await storage.read(key: 'pin_hash');
    final inputHash = sha256.convert(utf8.encode(pin)).toString();
    return storedHash == inputHash;
  }
}
```

**Re-authentication Rules**:
- After 5 minutes in background
- Before high-risk transactions (score >70)
- Before sensitive settings changes

---

### 2. Data Encryption

**At Rest**:
```dart
// SQLite encryption (SQLCipher)
final db = await openDatabase(
  path,
  version: 1,
  onCreate: _onCreate,
  password: _getDatabaseKey(),
);

Future<String> _getDatabaseKey() async {
  var key = await secureStorage.read(key: 'db_key');
  if (key == null) {
    key = base64Encode(generateRandomBytes(32));
    await secureStorage.write(key: 'db_key', value: key);
  }
  return key;
}
```

**Secure Storage**:
```dart
final storage = FlutterSecureStorage(
  aOptions: AndroidOptions(encryptedSharedPreferences: true),
  iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
);

// Store sensitive data
await storage.write(key: 'device_id', value: deviceId);
await storage.write(key: 'jwt_token', value: token);
```

---

### 3. Network Security

**HTTPS Only**:
```dart
final dio = Dio(BaseOptions(
  baseUrl: 'https://sentinelpay-api.onrender.com',
  connectTimeout: Duration(seconds: 5),
  receiveTimeout: Duration(seconds: 3),
));
```

**Certificate Pinning**:
```dart
dio.httpClientAdapter = IOHttpClientAdapter(
  createHttpClient: () {
    final client = HttpClient();
    client.badCertificateCallback = (cert, host, port) {
      return cert.sha256.toUpperCase() == EXPECTED_CERT_SHA256;
    };
    return client;
  },
);
```

**JWT Authentication**:
```dart
dio.interceptors.add(InterceptorsWrapper(
  onRequest: (options, handler) async {
    final token = await secureStorage.read(key: 'jwt_token');
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    return handler.next(options);
  },
));
```

---

### 4. Input Validation

```dart
class UPIValidator {
  static bool isValid(String upiId) {
    // Format: username@bankname
    final regex = RegExp(r'^[a-zA-Z0-9.\-_]{3,}@[a-zA-Z]{3,}$');
    return regex.hasMatch(upiId);
  }
}

class AmountValidator {
  static bool isValid(double amount) {
    return amount > 0 && amount <= 100000; // Max ₹1 lakh
  }
}
```

---

### 5. Rate Limiting (Client-Side)

```dart
class RateLimiter {
  final Map<String, List<DateTime>> _requests = {};
  final int maxRequestsPerMinute = 10;

  bool canMakeRequest(String endpoint) {
    final now = DateTime.now();
    _requests[endpoint] = (_requests[endpoint] ?? [])
        .where((t) => now.difference(t).inMinutes < 1)
        .toList();

    if (_requests[endpoint]!.length >= maxRequestsPerMinute) {
      return false;
    }

    _requests[endpoint]!.add(now);
    return true;
  }
}
```

---

### 6. Logging Security

```dart
class SecureLogger {
  static void log(String message, {Map<String, dynamic>? data}) {
    final sanitized = _sanitize(data);
    developer.log(message, name: 'SentinelPay', error: sanitized);
  }

  static Map<String, dynamic>? _sanitize(Map<String, dynamic>? data) {
    if (data == null) return null;
    
    final sensitive = ['pin', 'token', 'password', 'upi_id', 'amount'];
    return data.map((key, value) {
      if (sensitive.any((s) => key.toLowerCase().contains(s))) {
        return MapEntry(key, '***REDACTED***');
      }
      return MapEntry(key, value);
    });
  }
}
```

---

## Backend Security

### JWT Implementation

```python
from datetime import datetime, timedelta
import jwt

SECRET_KEY = os.getenv("JWT_SECRET")
ALGORITHM = "HS256"
ACCESS_TOKEN_EXPIRE_DAYS = 30

def create_access_token(device_id: str) -> str:
    expire = datetime.utcnow() + timedelta(days=ACCESS_TOKEN_EXPIRE_DAYS)
    payload = {
        "device_id": device_id,
        "exp": expire,
        "iat": datetime.utcnow()
    }
    return jwt.encode(payload, SECRET_KEY, algorithm=ALGORITHM)

def verify_token(token: str) -> str:
    try:
        payload = jwt.decode(token, SECRET_KEY, algorithms=[ALGORITHM])
        return payload["device_id"]
    except jwt.ExpiredSignatureError:
        raise HTTPException(status_code=401, detail="Token expired")
    except jwt.InvalidTokenError:
        raise HTTPException(status_code=401, detail="Invalid token")
```

### SQL Injection Prevention

```python
# Bad (vulnerable)
query = f"SELECT * FROM users WHERE device_id = '{device_id}'"

# Good (parameterized)
query = "SELECT * FROM users WHERE device_id = %s"
cursor.execute(query, (device_id,))
```

### CORS Configuration

```python
from fastapi.middleware.cors import CORSMiddleware

app.add_middleware(
    CORSMiddleware,
    allow_origins=["sentinelpay://"], # Mobile app only
    allow_credentials=True,
    allow_methods=["GET", "POST"],
    allow_headers=["Authorization", "Content-Type"],
)
```

---

## Privacy Principles

1. **Data Minimization**: Only collect device_id, no PII
2. **Local-First**: Transactions stay on device
3. **Anonymized Reports**: Community reports are anonymous
4. **No Tracking**: No analytics or third-party SDKs
5. **Transparent**: Privacy policy in app

**Status**: ✅ FROZEN
