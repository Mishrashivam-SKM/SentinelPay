# Flutter Mobile Architecture

Version: 1.0  
Status: FROZEN  
Date: July 24, 2026

---

## Overview

The Flutter mobile app follows **Clean Architecture** principles with clear separation between presentation, business logic, and data layers.

---

## Project Structure

```
lib/
├── main.dart
├── app/
│   ├── app.dart (MaterialApp configuration)
│   ├── router.dart (Navigation)
│   └── theme.dart (Design system)
├── core/
│   ├── constants/
│   │   ├── app_constants.dart
│   │   ├── risk_levels.dart
│   │   └── error_messages.dart
│   ├── errors/
│   │   ├── failures.dart
│   │   └── exceptions.dart
│   ├── utils/
│   │   ├── date_formatter.dart
│   │   ├── currency_formatter.dart
│   │   └── validators.dart
│   └── extensions/
│       ├── context_extensions.dart
│       └── string_extensions.dart
├── features/
│   ├── auth/
│   │   ├── data/
│   │   │   ├── models/
│   │   │   ├── repositories/
│   │   │   └── datasources/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   ├── repositories/
│   │   │   └── usecases/
│   │   └── presentation/
│   │       ├── providers/
│   │       ├── pages/
│   │       └── widgets/
│   ├── dashboard/
│   ├── scanner/
│   ├── analysis/
│   ├── history/
│   ├── community/
│   └── settings/
├── shared/
│   ├── widgets/
│   │   ├── risk_indicator.dart
│   │   ├── loading_overlay.dart
│   │   ├── error_view.dart
│   │   └── empty_state.dart
│   ├── models/
│   └── providers/
└── config/
    ├── environment.dart
    └── database_config.dart
```

---

## Layer Responsibilities

### 1. Presentation Layer

**Path**: `lib/features/{feature}/presentation/`

**Components**:
- **Pages**: Full-screen routes (e.g., `dashboard_page.dart`)
- **Widgets**: Reusable UI components
- **Providers**: Riverpod state providers

**Rules**:
- No business logic
- No direct data access
- Only depends on domain entities and providers
- All UI strings externalized (future i18n support)

**Example**:
```dart
class DashboardPage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(dashboardStatsProvider);
    
    return Scaffold(
      body: stats.when(
        data: (data) => DashboardContent(stats: data),
        loading: () => LoadingOverlay(),
        error: (error, stack) => ErrorView(error: error),
      ),
    );
  }
}
```

---

### 2. Domain Layer

**Path**: `lib/features/{feature}/domain/`

**Components**:
- **Entities**: Core business objects (immutable, pure Dart)
- **Repositories**: Abstract interfaces (contracts)
- **Use Cases**: Single-responsibility business operations

**Rules**:
- No Flutter dependencies
- No external package dependencies (except Dart SDK)
- Fully testable without UI

**Example Entity**:
```dart
class Transaction {
  final String id;
  final String upiId;
  final double amount;
  final String merchantName;
  final DateTime timestamp;
  final RiskAnalysis? analysis;

  const Transaction({
    required this.id,
    required this.upiId,
    required this.amount,
    required this.merchantName,
    required this.timestamp,
    this.analysis,
  });
}
```

**Example Repository Interface**:
```dart
abstract class TransactionRepository {
  Future<List<Transaction>> getTransactionHistory();
  Future<void> saveTransaction(Transaction transaction);
  Future<Transaction?> getTransactionById(String id);
}
```

**Example Use Case**:
```dart
class AnalyzeTransactionUseCase {
  final TransactionRepository repository;
  final FraudDetectionEngine engine;
  final ExplanationEngine explanationEngine;

  AnalyzeTransactionUseCase({
    required this.repository,
    required this.engine,
    required this.explanationEngine,
  });

  Future<RiskAnalysis> execute(Transaction transaction) async {
    // 1. Extract features
    final features = await _extractFeatures(transaction);
    
    // 2. Run fraud detection
    final riskScore = await engine.calculateRiskScore(features);
    
    // 3. Generate explanation
    final explanation = await explanationEngine.explain(features, riskScore);
    
    return RiskAnalysis(
      riskScore: riskScore,
      riskLevel: _mapToRiskLevel(riskScore),
      explanation: explanation,
      timestamp: DateTime.now(),
    );
  }
}
```

---

### 3. Data Layer

**Path**: `lib/features/{feature}/data/`

**Components**:
- **Models**: JSON-serializable data transfer objects
- **Repositories**: Concrete implementations
- **Data Sources**: Local (SQLite) and Remote (API)

**Example Model**:
```dart
@JsonSerializable()
class TransactionModel {
  final String id;
  final String upiId;
  final double amount;
  final String merchantName;
  final String timestamp;

  TransactionModel({
    required this.id,
    required this.upiId,
    required this.amount,
    required this.merchantName,
    required this.timestamp,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionModelFromJson(json);

  Map<String, dynamic> toJson() => _$TransactionModelToJson(this);

  Transaction toEntity() => Transaction(
        id: id,
        upiId: upiId,
        amount: amount,
        merchantName: merchantName,
        timestamp: DateTime.parse(timestamp),
      );
}
```

**Example Repository Implementation**:
```dart
class TransactionRepositoryImpl implements TransactionRepository {
  final LocalDataSource localDataSource;
  final RemoteDataSource? remoteDataSource;

  TransactionRepositoryImpl({
    required this.localDataSource,
    this.remoteDataSource,
  });

  @override
  Future<List<Transaction>> getTransactionHistory() async {
    try {
      final models = await localDataSource.getTransactions();
      return models.map((m) => m.toEntity()).toList();
    } catch (e) {
      throw DatabaseException(e.toString());
    }
  }

  @override
  Future<void> saveTransaction(Transaction transaction) async {
    final model = TransactionModel.fromEntity(transaction);
    await localDataSource.insertTransaction(model);
  }
}
```

---

## State Management (Riverpod)

### Provider Types

1. **Provider**: Immutable, synchronous values
2. **StateProvider**: Mutable state
3. **FutureProvider**: Async operations
4. **StreamProvider**: Real-time data streams
5. **StateNotifierProvider**: Complex state management

### Example Providers

```dart
// Simple value provider
final riskThresholdProvider = Provider<int>((ref) => 70);

// Async data provider
final transactionHistoryProvider = FutureProvider<List<Transaction>>((ref) async {
  final repository = ref.read(transactionRepositoryProvider);
  return repository.getTransactionHistory();
});

// State notifier for complex state
class AnalysisState {
  final bool isAnalyzing;
  final RiskAnalysis? result;
  final String? error;

  AnalysisState({
    this.isAnalyzing = false,
    this.result,
    this.error,
  });

  AnalysisState copyWith({
    bool? isAnalyzing,
    RiskAnalysis? result,
    String? error,
  }) {
    return AnalysisState(
      isAnalyzing: isAnalyzing ?? this.isAnalyzing,
      result: result ?? this.result,
      error: error ?? this.error,
    );
  }
}

class AnalysisNotifier extends StateNotifier<AnalysisState> {
  final AnalyzeTransactionUseCase useCase;

  AnalysisNotifier(this.useCase) : super(AnalysisState());

  Future<void> analyzeTransaction(Transaction transaction) async {
    state = state.copyWith(isAnalyzing: true, error: null);
    
    try {
      final result = await useCase.execute(transaction);
      state = state.copyWith(isAnalyzing: false, result: result);
    } catch (e) {
      state = state.copyWith(isAnalyzing: false, error: e.toString());
    }
  }
}

final analysisProvider = StateNotifierProvider<AnalysisNotifier, AnalysisState>((ref) {
  final useCase = ref.read(analyzeTransactionUseCaseProvider);
  return AnalysisNotifier(useCase);
});
```

---

## Navigation Architecture

### Router Pattern

```dart
class AppRouter {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String biometricSetup = '/biometric-setup';
  static const String dashboard = '/dashboard';
  static const String scanner = '/scanner';
  static const String analysis = '/analysis';
  static const String history = '/history';
  static const String settings = '/settings';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => SplashPage());
      case dashboard:
        return MaterialPageRoute(builder: (_) => DashboardPage());
      case scanner:
        return SlideFromBottomRoute(page: ScannerPage());
      case analysis:
        final args = settings.arguments as AnalysisArguments;
        return FadeInRoute(page: AnalysisPage(transaction: args.transaction));
      default:
        return MaterialPageRoute(
          builder: (_) => ErrorPage(message: 'Route not found'),
        );
    }
  }
}
```

### Custom Transitions

```dart
class SlideFromBottomRoute extends PageRouteBuilder {
  final Widget page;

  SlideFromBottomRoute({required this.page})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(0.0, 1.0);
            const end = Offset.zero;
            const curve = Curves.easeInOutCubic;
            
            var tween = Tween(begin: begin, end: end).chain(
              CurveTween(curve: curve),
            );
            
            return SlideTransition(
              position: animation.drive(tween),
              child: child,
            );
          },
          transitionDuration: Duration(milliseconds: 250),
        );
}
```

---

## Performance Optimization

### 1. Widget Optimization

```dart
// Use const constructors where possible
const RiskIndicator(level: RiskLevel.safe)

// Use RepaintBoundary for expensive widgets
RepaintBoundary(
  child: ComplexChart(data: transactionData),
)

// Cache complex widgets
class _CachedRiskIndicator extends StatelessWidget {
  static final _cache = <RiskLevel, Widget>{};
  
  final RiskLevel level;
  
  const _CachedRiskIndicator(this.level);
  
  @override
  Widget build(BuildContext context) {
    return _cache.putIfAbsent(
      level,
      () => _buildIndicator(level),
    );
  }
}
```

### 2. Image Optimization

```dart
// Use cached network images
CachedNetworkImage(
  imageUrl: merchantLogoUrl,
  placeholder: (context, url) => ShimmerPlaceholder(),
  errorWidget: (context, url, error) => DefaultMerchantIcon(),
  memCacheWidth: 200, // Resize for memory efficiency
)

// Preload critical images
Future<void> precacheImages(BuildContext context) async {
  await precacheImage(AssetImage('assets/images/onboarding_1.png'), context);
}
```

### 3. List Optimization

```dart
// Use ListView.builder for long lists
ListView.builder(
  itemCount: transactions.length,
  itemBuilder: (context, index) {
    final transaction = transactions[index];
    return TransactionTile(transaction: transaction);
  },
  // Add keys for efficient updates
  itemBuilder: (context, index) {
    return TransactionTile(
      key: ValueKey(transactions[index].id),
      transaction: transactions[index],
    );
  },
)
```

---

## Error Handling

### Failure Classes

```dart
abstract class Failure {
  final String message;
  const Failure(this.message);
}

class NetworkFailure extends Failure {
  const NetworkFailure([String message = 'Network error']) : super(message);
}

class DatabaseFailure extends Failure {
  const DatabaseFailure([String message = 'Database error']) : super(message);
}

class AuthFailure extends Failure {
  const AuthFailure([String message = 'Authentication failed']) : super(message);
}

class ValidationFailure extends Failure {
  const ValidationFailure(String message) : super(message);
}
```

### Error Handling Pattern

```dart
// In use case
Future<Either<Failure, RiskAnalysis>> execute(Transaction transaction) async {
  try {
    final result = await _performAnalysis(transaction);
    return Right(result);
  } on NetworkException catch (e) {
    return Left(NetworkFailure(e.message));
  } on DatabaseException catch (e) {
    return Left(DatabaseFailure(e.message));
  } catch (e) {
    return Left(Failure('Unexpected error: $e'));
  }
}

// In provider
final analysisProvider = FutureProvider.family<RiskAnalysis, Transaction>(
  (ref, transaction) async {
    final useCase = ref.read(analyzeTransactionUseCaseProvider);
    final result = await useCase.execute(transaction);
    
    return result.fold(
      (failure) => throw Exception(failure.message),
      (analysis) => analysis,
    );
  },
);

// In widget
ref.watch(analysisProvider(transaction)).when(
  data: (analysis) => AnalysisView(analysis: analysis),
  loading: () => LoadingView(),
  error: (error, stack) => ErrorView(
    message: error.toString(),
    onRetry: () => ref.refresh(analysisProvider(transaction)),
  ),
)
```

---

## Testing Strategy

### Unit Tests

```dart
void main() {
  group('AnalyzeTransactionUseCase', () {
    late MockTransactionRepository mockRepository;
    late MockFraudEngine mockEngine;
    late AnalyzeTransactionUseCase useCase;

    setUp(() {
      mockRepository = MockTransactionRepository();
      mockEngine = MockFraudEngine();
      useCase = AnalyzeTransactionUseCase(
        repository: mockRepository,
        engine: mockEngine,
      );
    });

    test('should return RiskAnalysis with high risk for suspicious transaction', () async {
      // Arrange
      final transaction = Transaction(
        id: '1',
        amount: 100000,
        upiId: 'scammer@upi',
        merchantName: 'Suspicious Merchant',
        timestamp: DateTime.now(),
      );
      
      when(mockEngine.calculateRiskScore(any))
          .thenAnswer((_) async => 85.0);

      // Act
      final result = await useCase.execute(transaction);

      // Assert
      expect(result.riskScore, 85.0);
      expect(result.riskLevel, RiskLevel.high);
      verify(mockEngine.calculateRiskScore(any)).called(1);
    });
  });
}
```

### Widget Tests

```dart
void main() {
  testWidgets('RiskIndicator shows correct color for risk level', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: RiskIndicator(level: RiskLevel.high),
        ),
      ),
    );

    final indicator = find.byType(RiskIndicator);
    expect(indicator, findsOneWidget);

    final container = tester.widget<Container>(find.descendant(
      of: indicator,
      matching: find.byType(Container),
    ));

    expect(
      (container.decoration as BoxDecoration).color,
      AppColors.riskHigh,
    );
  });
}
```

---

## Accessibility

### Semantic Labels

```dart
Semantics(
  label: 'Risk indicator showing ${riskLevel.name} risk',
  hint: 'Tap for more details',
  child: GestureDetector(
    onTap: _showDetails,
    child: RiskBadge(level: riskLevel),
  ),
)
```

### Screen Reader Optimization

```dart
// Announce important changes
SemanticsService.announce(
  'Analysis complete. Risk level: ${riskLevel.name}',
  TextDirection.ltr,
);

// Exclude decorative elements
ExcludeSemantics(
  child: DecorativeImage(),
)

// Merge related elements
MergeSemantics(
  child: Row(
    children: [
      Icon(Icons.warning),
      Text('High Risk'),
    ],
  ),
)
```

### Touch Target Size

```dart
// Minimum 44dp touch targets
SizedBox(
  width: 44,
  height: 44,
  child: IconButton(
    icon: Icon(Icons.info),
    onPressed: _showInfo,
  ),
)
```

---

## Conclusion

This Flutter architecture provides:

- ✅ Clean separation of concerns
- ✅ Testable business logic
- ✅ Scalable project structure
- ✅ Type-safe state management
- ✅ Performance-optimized
- ✅ Accessible by design
- ✅ Error-resilient

**Status**: ✅ FROZEN
