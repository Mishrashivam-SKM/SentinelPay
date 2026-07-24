# FastAPI Backend Architecture

Version: 1.0  
Status: FROZEN  
Date: July 24, 2026

---

## Overview

Stateless REST API backend for community intelligence features only. All fraud detection runs on-device.

## API Endpoints

### Health Check
```
GET /api/v1/health
Response: { "status": "healthy", "timestamp": "2026-07-24T10:30:00Z" }
```

### Device Registration
```
POST /api/v1/auth/register
Body: { "device_id": "uuid", "device_info": {...} }
Response: { "jwt_token": "...", "refresh_token": "..." }
```

### Community Report Submission
```
POST /api/v1/community/report
Headers: Authorization: Bearer <jwt>
Body: {
  "report_type": "merchant" | "upi_id" | "phone" | "qr_code",
  "identifier": "merchant@upi",
  "scam_category": "fake_refund" | "investment" | "digital_arrest" | "lottery" | "customer_care" | "otp",
  "description": "Optional details",
  "timestamp": "2026-07-24T10:30:00Z"
}
Response: { "report_id": "uuid", "status": "submitted" }
```

### Community Trust Score Retrieval
```
GET /api/v1/community/trust-score/{identifier_type}/{identifier}
Headers: Authorization: Bearer <jwt>
Response: {
  "identifier": "merchant@upi",
  "trust_score": 45,
  "report_count": 12,
  "last_updated": "2026-07-24T10:00:00Z"
}
```

## Project Structure

```
backend/
├── app/
│   ├── main.py (FastAPI app initialization)
│   ├── config.py (Environment configuration)
│   ├── database.py (SQLAlchemy setup)
│   ├── dependencies.py (Dependency injection)
│   ├── middleware/
│   │   ├── auth.py (JWT verification)
│   │   ├── rate_limit.py (Token bucket)
│   │   └── cors.py (CORS configuration)
│   ├── models/
│   │   ├── device.py (Device ORM)
│   │   ├── report.py (CommunityReport ORM)
│   │   └── trust_score.py (TrustScore ORM)
│   ├── schemas/
│   │   ├── auth.py (Pydantic request/response)
│   │   ├── report.py
│   │   └── trust_score.py
│   ├── routers/
│   │   ├── auth.py (/auth endpoints)
│   │   ├── community.py (/community endpoints)
│   │   └── health.py (/health endpoint)
│   ├── services/
│   │   ├── auth_service.py (JWT generation, validation)
│   │   ├── report_service.py (Report processing)
│   │   └── trust_score_service.py (Score calculation)
│   └── utils/
│       ├── jwt.py
│       ├── validators.py
│       └── exceptions.py
├── tests/
├── alembic/ (Database migrations)
├── requirements.txt
├── Dockerfile
├── docker-compose.yml
└── .env.example
```

## Authentication Flow

```python
from fastapi import Depends, HTTPException, status
from fastapi.security import HTTPBearer, HTTPAuthorizationCredentials
import jwt

security = HTTPBearer()

def verify_token(credentials: HTTPAuthorizationCredentials = Depends(security)):
    token = credentials.credentials
    try:
        payload = jwt.decode(token, SECRET_KEY, algorithms=["HS256"])
        device_id = payload.get("device_id")
        if device_id is None:
            raise HTTPException(status_code=401, detail="Invalid token")
        return device_id
    except jwt.ExpiredSignatureError:
        raise HTTPException(status_code=401, detail="Token expired")
    except jwt.InvalidTokenError:
        raise HTTPException(status_code=401, detail="Invalid token")

@router.post("/community/report")
async def submit_report(
    report: ReportCreate,
    device_id: str = Depends(verify_token),
    db: Session = Depends(get_db)
):
    return await report_service.create_report(db, report, device_id)
```

## Rate Limiting

```python
from fastapi import Request, HTTPException
import time
from collections import defaultdict

class RateLimiter:
    def __init__(self, requests_per_minute: int = 100):
        self.rpm = requests_per_minute
        self.requests = defaultdict(list)
    
    async def __call__(self, request: Request):
        device_id = request.state.device_id
        now = time.time()
        
        # Clean old requests
        self.requests[device_id] = [
            req_time for req_time in self.requests[device_id]
            if now - req_time < 60
        ]
        
        # Check limit
        if len(self.requests[device_id]) >= self.rpm:
            raise HTTPException(status_code=429, detail="Rate limit exceeded")
        
        self.requests[device_id].append(now)
```

## Database Models

```python
from sqlalchemy import Column, String, Integer, Float, DateTime, Enum
from sqlalchemy.dialects.postgresql import UUID
import enum

class ScamCategory(enum.Enum):
    FAKE_REFUND = "fake_refund"
    INVESTMENT = "investment"
    DIGITAL_ARREST = "digital_arrest"
    LOTTERY = "lottery"
    CUSTOMER_CARE = "customer_care"
    OTP = "otp"

class CommunityReport(Base):
    __tablename__ = "community_reports"
    
    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    device_id = Column(UUID(as_uuid=True), nullable=False)
    report_type = Column(String(50), nullable=False)
    identifier = Column(String(255), nullable=False, index=True)
    scam_category = Column(Enum(ScamCategory), nullable=False)
    description = Column(String(1000), nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow)
    
class TrustScore(Base):
    __tablename__ = "trust_scores"
    
    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    identifier = Column(String(255), unique=True, nullable=False, index=True)
    trust_score = Column(Float, default=100.0)  # 0-100
    report_count = Column(Integer, default=0)
    last_updated = Column(DateTime, default=datetime.utcnow)
```

## Trust Score Calculation

```python
async def calculate_trust_score(identifier: str, db: Session) -> float:
    reports = db.query(CommunityReport).filter(
        CommunityReport.identifier == identifier
    ).all()
    
    if not reports:
        return 100.0
    
    # Simple scoring: -5 points per report, minimum 0
    score = max(0, 100 - (len(reports) * 5))
    return score
```

## Deployment (Render)

### Dockerfile
```dockerfile
FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app/ ./app/
COPY alembic/ ./alembic/

CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
```

### render.yaml
```yaml
services:
  - type: web
    name: sentinelpay-api
    env: python
    buildCommand: "pip install -r requirements.txt"
    startCommand: "uvicorn app.main:app --host 0.0.0.0 --port $PORT"
    envVars:
      - key: DATABASE_URL
        fromDatabase:
          name: sentinelpay-db
          property: connectionString
      - key: JWT_SECRET
        generateValue: true
      - key: ENVIRONMENT
        value: production

databases:
  - name: sentinelpay-db
    plan: free
```

## Cold Start Mitigation

```python
# Health check endpoint keeps service warm
@app.get("/api/v1/health")
async def health_check():
    return {
        "status": "healthy",
        "timestamp": datetime.utcnow().isoformat(),
        "version": "1.0.0"
    }

# Pre-demo warmup script
# warmup.sh
#!/bin/bash
echo "Warming up backend..."
for i in {1..5}; do
  curl -s https://sentinelpay-api.onrender.com/api/v1/health > /dev/null
  echo "Ping $i sent"
  sleep 2
done
echo "Backend warmed up!"
```

## Error Handling

```python
from fastapi import FastAPI, Request
from fastapi.responses import JSONResponse

@app.exception_handler(Exception)
async def global_exception_handler(request: Request, exc: Exception):
    return JSONResponse(
        status_code=500,
        content={
            "error": "Internal server error",
            "detail": str(exc) if ENVIRONMENT == "development" else "An error occurred"
        }
    )

class ValidationError(Exception):
    pass

@app.exception_handler(ValidationError)
async def validation_exception_handler(request: Request, exc: ValidationError):
    return JSONResponse(
        status_code=400,
        content={"error": "Validation error", "detail": str(exc)}
    )
```

## Testing

```python
from fastapi.testclient import TestClient
import pytest

@pytest.fixture
def client():
    return TestClient(app)

def test_submit_report(client, valid_jwt_token):
    response = client.post(
        "/api/v1/community/report",
        headers={"Authorization": f"Bearer {valid_jwt_token}"},
        json={
            "report_type": "merchant",
            "identifier": "scammer@upi",
            "scam_category": "fake_refund",
            "description": "Fake refund scam"
        }
    )
    assert response.status_code == 200
    assert "report_id" in response.json()
```

**Status**: ✅ FROZEN
