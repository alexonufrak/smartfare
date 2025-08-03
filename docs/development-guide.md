# SmartFare Development Guide

## 🚀 Quick Start

### 1. Development Setup

#### Prerequisites
```bash
# Check Flutter installation
flutter doctor

# Expected output should show:
# ✓ Flutter
# ✓ Android toolchain
# ✓ Xcode (for macOS)
# ✓ Chrome
# ✓ Android Studio
# ✓ VS Code or IntelliJ
```

#### Initial Setup
```bash
# Get dependencies
flutter pub get

# Generate code (for retrofit, injectable, etc.)
flutter pub run build_runner build --delete-conflicting-outputs

# Run the app in debug mode
flutter run
```

### 2. Code Architecture

#### Clean Architecture Layers

1. **Presentation Layer** (UI)
   - Pages/Screens
   - Widgets
   - BLoCs/Cubits
   - UI models

2. **Domain Layer** (Business Logic)
   - Entities
   - Use Cases
   - Repository Interfaces

3. **Data Layer** (Data Management)
   - Repository Implementations
   - Data Sources (Remote/Local)
   - Models (DTOs)
   - Mappers

#### Example Implementation

```dart
// Domain Entity
class Trip {
  final String id;
  final Location origin;
  final Location destination;
  final double fare;
  final int pointsEarned;
}

// Use Case
class CalculateTripFareUseCase {
  final TripRepository repository;
  
  Future<Either<Failure, Trip>> execute(TripRequest request) {
    return repository.calculateFare(request);
  }
}

// BLoC
class TripPlannerBloc extends Bloc<TripPlannerEvent, TripPlannerState> {
  final CalculateTripFareUseCase calculateFare;
  
  TripPlannerBloc(this.calculateFare) : super(TripPlannerInitial()) {
    on<CalculateFareRequested>(_onCalculateFareRequested);
  }
  
  Future<void> _onCalculateFareRequested(
    CalculateFareRequested event,
    Emitter<TripPlannerState> emit,
  ) async {
    emit(TripPlannerLoading());
    
    final result = await calculateFare.execute(event.request);
    
    result.fold(
      (failure) => emit(TripPlannerError(failure.message)),
      (trip) => emit(TripPlannerLoaded(trip)),
    );
  }
}
```

### 3. State Management with BLoC

#### Creating a New Feature

1. **Define Events**
```dart
abstract class FeatureEvent extends Equatable {
  const FeatureEvent();
}

class LoadDataRequested extends FeatureEvent {
  final String param;
  const LoadDataRequested(this.param);
  
  @override
  List<Object?> get props => [param];
}
```

2. **Define States**
```dart
abstract class FeatureState extends Equatable {
  const FeatureState();
}

class FeatureInitial extends FeatureState {
  @override
  List<Object?> get props => [];
}

class FeatureLoading extends FeatureState {
  @override
  List<Object?> get props => [];
}

class FeatureLoaded extends FeatureState {
  final Data data;
  const FeatureLoaded(this.data);
  
  @override
  List<Object?> get props => [data];
}
```

3. **Implement BLoC**
```dart
class FeatureBloc extends Bloc<FeatureEvent, FeatureState> {
  final UseCase useCase;
  
  FeatureBloc(this.useCase) : super(FeatureInitial()) {
    on<LoadDataRequested>(_onLoadDataRequested);
  }
}
```

### 4. Working with GTFS Data

#### Parsing GTFS Static Data
```dart
class GTFSParser {
  Future<List<Stop>> parseStops(String csvData) async {
    final lines = csvData.split('\n');
    final headers = lines[0].split(',');
    
    return lines.skip(1).map((line) {
      final values = line.split(',');
      return Stop.fromCsv(Map.fromIterables(headers, values));
    }).toList();
  }
}
```

#### Handling GTFS Realtime
```dart
class GTFSRealtimeService {
  final Dio dio;
  
  Stream<VehiclePosition> getVehiclePositions() async* {
    final response = await dio.get(
      'https://api.transit.agency/gtfs-rt/vehicle-positions',
      options: Options(responseType: ResponseType.bytes),
    );
    
    final feedMessage = FeedMessage.fromBuffer(response.data);
    
    for (final entity in feedMessage.entity) {
      if (entity.hasVehicle()) {
        yield VehiclePosition.fromProtobuf(entity.vehicle);
      }
    }
  }
}
```

### 5. API Integration

#### Setting up Retrofit
```dart
@RestApi(baseUrl: "https://api.smartfare.io/v1/")
abstract class SmartFareApi {
  factory SmartFareApi(Dio dio, {String baseUrl}) = _SmartFareApi;
  
  @GET("/trips/plan")
  Future<TripPlanResponse> planTrip(
    @Query("origin") String origin,
    @Query("destination") String destination,
    @Query("time") String departureTime,
  );
  
  @POST("/rewards/claim")
  Future<RewardResponse> claimReward(@Body() ClaimRewardRequest request);
}
```

#### Dio Configuration
```dart
Dio configureDio() {
  final dio = Dio();
  
  dio.options.connectTimeout = const Duration(seconds: 30);
  dio.options.receiveTimeout = const Duration(seconds: 30);
  
  dio.interceptors.addAll([
    AuthInterceptor(),
    if (kDebugMode) PrettyDioLogger(),
    RetryInterceptor(dio: dio),
  ]);
  
  return dio;
}
```

### 6. Testing Guidelines

#### Unit Tests
```dart
void main() {
  group('CalculateTripFareUseCase', () {
    late CalculateTripFareUseCase useCase;
    late MockTripRepository mockRepository;
    
    setUp(() {
      mockRepository = MockTripRepository();
      useCase = CalculateTripFareUseCase(mockRepository);
    });
    
    test('should return Trip when calculation is successful', () async {
      // Arrange
      final request = TripRequest(origin: 'A', destination: 'B');
      final expectedTrip = Trip(id: '1', fare: 2.50);
      
      when(mockRepository.calculateFare(request))
          .thenAnswer((_) async => Right(expectedTrip));
      
      // Act
      final result = await useCase.execute(request);
      
      // Assert
      expect(result, Right(expectedTrip));
      verify(mockRepository.calculateFare(request));
    });
  });
}
```

#### Widget Tests
```dart
void main() {
  testWidgets('TripPlannerPage displays correctly', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider(
          create: (_) => MockTripPlannerBloc(),
          child: const TripPlannerPage(),
        ),
      ),
    );
    
    expect(find.text('Plan Your Trip'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(2));
    expect(find.byType(ElevatedButton), findsOneWidget);
  });
}
```

#### BLoC Tests
```dart
blocTest<TripPlannerBloc, TripPlannerState>(
  'emits [Loading, Loaded] when trip calculation succeeds',
  build: () => TripPlannerBloc(mockUseCase),
  act: (bloc) => bloc.add(CalculateFareRequested(request)),
  expect: () => [
    TripPlannerLoading(),
    TripPlannerLoaded(expectedTrip),
  ],
);
```

### 7. Performance Optimization

#### Image Optimization
```dart
CachedNetworkImage(
  imageUrl: url,
  placeholder: (context, url) => const CircularProgressIndicator(),
  errorWidget: (context, url, error) => const Icon(Icons.error),
  memCacheWidth: 300, // Resize for memory efficiency
)
```

#### List Performance
```dart
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) {
    return ListTile(
      key: ValueKey(items[index].id), // Use keys for better performance
      title: Text(items[index].title),
    );
  },
  addAutomaticKeepAlives: false, // Disable to save memory
  addRepaintBoundaries: false,
)
```

### 8. Debugging Tips

#### Debug Prints
```dart
// Use the logger package instead of print
final logger = Logger();

logger.d('Debug message');
logger.i('Info message');
logger.w('Warning message');
logger.e('Error message');
```

#### Flutter Inspector
- Use Flutter Inspector in VS Code/Android Studio
- Enable "Select Widget Mode" to inspect UI elements
- Check the Widget Tree for layout issues
- Use the Performance overlay for FPS monitoring

#### Network Debugging
```dart
// Enable in debug mode only
if (kDebugMode) {
  dio.interceptors.add(PrettyDioLogger(
    requestHeader: true,
    requestBody: true,
    responseHeader: true,
  ));
}
```

### 9. Git Workflow

#### Branch Naming
- `feature/feature-name` - New features
- `bugfix/bug-description` - Bug fixes
- `hotfix/critical-fix` - Critical production fixes
- `chore/task-description` - Maintenance tasks

#### Commit Messages
```bash
# Format: <type>(<scope>): <subject>

feat(auth): add biometric authentication
fix(trip-planner): resolve fare calculation error
docs(readme): update installation instructions
style(home): improve button styling
refactor(rewards): simplify points calculation
test(auth): add unit tests for login
chore(deps): update Flutter to 3.16
```

### 10. Common Issues & Solutions

#### Issue: Build Runner Conflicts
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

#### Issue: iOS Pod Installation
```bash
cd ios
pod deintegrate
pod install --repo-update
```

#### Issue: Android Gradle Sync
```bash
cd android
./gradlew clean
./gradlew build
```

### 11. Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [BLoC Library](https://bloclibrary.dev)
- [GTFS Reference](https://developers.google.com/transit/gtfs)
- [Material Design Guidelines](https://material.io/design)

### 12. Code Review Checklist

- [ ] Code follows the project's style guidelines
- [ ] Self-review performed
- [ ] Comments added for complex logic
- [ ] Tests written and passing
- [ ] No console.log or print statements
- [ ] Documentation updated if needed
- [ ] No sensitive data exposed
- [ ] Performance considerations addressed
- [ ] Accessibility features implemented
- [ ] Error handling in place