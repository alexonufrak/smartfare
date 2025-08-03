# SmartFare Technical Architecture Document
Version: 1.0
Date: August 2, 2025

## 1. System Architecture Overview

```mermaid
graph TB
    subgraph "Client Layer"
        A[Flutter Mobile App<br/>iOS/Android]
    end
    
    subgraph "API Gateway"
        B[API Gateway<br/>AWS API Gateway/Cloud Endpoints]
    end
    
    subgraph "Backend Services"
        C[Auth Service<br/>Firebase Auth/Auth0]
        D[User Service<br/>Node.js/FastAPI]
        E[Trip Planning Service<br/>Node.js + GTFS]
        F[Fare Calculation Service<br/>Python/Node.js]
        G[Rewards Service<br/>Node.js]
        H[Notification Service<br/>FCM/APNS]
    end
    
    subgraph "Data Layer"
        I[(User Database<br/>Firestore/DynamoDB)]
        J[(Transit Data<br/>PostGIS/MongoDB)]
        K[(Analytics<br/>BigQuery)]
        L[Cache<br/>Redis]
    end
    
    subgraph "External Services"
        M[Transit Agency APIs<br/>GTFS/GTFS-RT]
        N[Payment Gateway<br/>Stripe Connect]
        O[Partner APIs<br/>Rewards Partners]
    end
    
    A --> B
    B --> C
    B --> D
    B --> E
    B --> F
    B --> G
    B --> H
    
    D --> I
    E --> J
    E --> L
    F --> J
    F --> L
    G --> I
    
    E --> M
    D --> N
    G --> O
    
    D --> K
    F --> K
    G --> K
```

## 2. Frontend Architecture (Flutter)

### 2.1 Project Structure
```
smartfare/
├── lib/
│   ├── main.dart
│   ├── core/
│   │   ├── constants/
│   │   ├── errors/
│   │   ├── utils/
│   │   └── theme/
│   ├── data/
│   │   ├── datasources/
│   │   ├── models/
│   │   └── repositories/
│   ├── domain/
│   │   ├── entities/
│   │   ├── repositories/
│   │   └── usecases/
│   ├── presentation/
│   │   ├── bloc/
│   │   ├── pages/
│   │   └── widgets/
│   └── injection_container.dart
├── test/
├── assets/
└── pubspec.yaml
```

### 2.2 Key Flutter Packages
```yaml
dependencies:
  # Core
  flutter:
    sdk: flutter
  
  # State Management
  flutter_bloc: ^8.1.3
  equatable: ^2.0.5
  
  # Dependency Injection
  get_it: ^7.6.0
  injectable: ^2.3.2
  
  # Navigation
  go_router: ^13.0.0
  
  # Maps & Location
  flutter_map: ^6.0.0
  geolocator: ^11.0.0
  flutter_background_geolocation: ^4.13.0
  
  # GTFS & Transit
  gtfs_realtime_bindings: ^1.0.0
  protobuf: ^3.1.0
  
  # Networking
  dio: ^5.4.0
  retrofit: ^4.0.3
  
  # Local Storage
  hive: ^2.2.3
  shared_preferences: ^2.2.2
  
  # Authentication
  firebase_auth: ^4.15.0
  google_sign_in: ^6.1.5
  
  # Notifications
  firebase_messaging: ^14.7.6
  flutter_local_notifications: ^16.2.0
  
  # UI/UX
  flutter_svg: ^2.0.9
  lottie: ^3.0.0
  shimmer: ^3.0.0
  
  # Gamification
  confetti: ^0.7.0
  percent_indicator: ^4.2.3
```

### 2.3 Architecture Pattern: Clean Architecture with BLoC

```dart
// Domain Layer - Entity
class Trip {
  final String id;
  final Location origin;
  final Location destination;
  final DateTime departureTime;
  final double baseFare;
  final double dynamicFare;
  final int pointsEarned;
  final List<Route> routes;
}

// Domain Layer - Use Case
class CalculateTripFare {
  final TripRepository repository;
  
  Future<Either<Failure, Trip>> execute(TripRequest request) async {
    return await repository.calculateFare(request);
  }
}

// Presentation Layer - BLoC
class TripPlannerBloc extends Bloc<TripPlannerEvent, TripPlannerState> {
  final CalculateTripFare calculateTripFare;
  
  TripPlannerBloc(this.calculateTripFare) : super(TripPlannerInitial()) {
    on<CalculateFareRequested>(_onCalculateFareRequested);
  }
}
```

## 3. Backend Architecture

### 3.1 Microservices Architecture

#### Auth Service
- **Technology**: Firebase Auth or Auth0
- **Features**: OAuth2, JWT tokens, social login
- **Endpoints**: /auth/login, /auth/register, /auth/refresh

#### User Service
- **Technology**: Node.js with Express or Python FastAPI
- **Database**: Firestore/DynamoDB
- **Features**: Profile management, payment method linking
- **Endpoints**: /users/:id, /users/:id/payment-methods

#### Trip Planning Service
- **Technology**: Node.js with GTFS libraries
- **Cache**: Redis for frequent routes
- **Features**: Multi-modal routing, real-time updates
- **Endpoints**: /trips/plan, /trips/realtime/:tripId

#### Fare Calculation Service
- **Technology**: Python with NumPy for complex calculations
- **Features**: Dynamic pricing algorithm, peak/off-peak detection
- **Endpoints**: /fares/calculate, /fares/current-multiplier

#### Rewards Service
- **Technology**: Node.js with event-driven architecture
- **Features**: Point calculation, badge system, leaderboards
- **Endpoints**: /rewards/balance, /rewards/redeem, /rewards/history

### 3.2 API Design (RESTful + GraphQL consideration)

```typescript
// Example API Endpoints
POST   /api/v1/trips/plan
GET    /api/v1/trips/:tripId
GET    /api/v1/fares/estimate?origin=&destination=&time=
POST   /api/v1/rewards/claim
GET    /api/v1/users/:userId/stats
WebSocket /api/v1/realtime/vehicle-positions
```

## 4. Database Design

### 4.1 User Data (NoSQL - Firestore/DynamoDB)
```json
{
  "userId": "uuid",
  "profile": {
    "email": "user@example.com",
    "name": "John Doe",
    "phoneNumber": "+1234567890",
    "createdAt": "2025-01-01T00:00:00Z"
  },
  "paymentMethods": [{
    "id": "pm_123",
    "type": "smartrip",
    "lastFour": "1234",
    "isDefault": true
  }],
  "rewards": {
    "points": 1500,
    "tier": "silver",
    "lifetimePoints": 5000
  },
  "preferences": {
    "notifications": true,
    "accessibility": false,
    "defaultOrigin": "geopoint"
  }
}
```

### 4.2 Transit Data (PostGIS for spatial queries)
```sql
-- Stops table with spatial indexing
CREATE TABLE stops (
    stop_id VARCHAR PRIMARY KEY,
    stop_name VARCHAR NOT NULL,
    location GEOGRAPHY(POINT, 4326),
    stop_type VARCHAR
);

-- Routes with dynamic fare multipliers
CREATE TABLE route_fares (
    route_id VARCHAR,
    time_period VARCHAR,
    multiplier DECIMAL(3,2),
    effective_date DATE
);
```

### 4.3 Analytics Data (BigQuery)
- Trip patterns and user behavior
- Peak hour analysis
- Revenue optimization metrics
- A/B testing results

## 5. Key Integrations

### 5.1 GTFS/GTFS-RT Integration
```dart
class GTFSService {
  final String gtfsStaticUrl;
  final String gtfsRealtimeUrl;
  
  Future<List<Stop>> fetchStops() async {
    // Parse GTFS static data
  }
  
  Stream<VehiclePosition> getRealtimePositions() {
    // Parse GTFS-RT protobuf feed
  }
}
```

### 5.2 Payment Integration
- **Primary**: Stripe Connect for handling transit card linking
- **Alternative**: Direct integration with transit agency APIs
- **Security**: PCI compliance, tokenization

### 5.3 Push Notifications
```dart
class NotificationService {
  // Firebase Cloud Messaging for cross-platform
  Future<void> sendFareAlert(String userId, FareChange change) async {
    // Send targeted notification about fare changes
  }
}
```

## 6. Security Architecture

### 6.1 Authentication & Authorization
- OAuth 2.0 with JWT tokens
- Refresh token rotation
- Biometric authentication support
- Role-based access control (RBAC)

### 6.2 Data Security
- End-to-end encryption for sensitive data
- API rate limiting and DDoS protection
- Regular security audits
- GDPR/CCPA compliance

### 6.3 Payment Security
- PCI DSS compliance
- Tokenization of payment methods
- Secure vault for transit card credentials
- Fraud detection mechanisms

## 7. Scalability & Performance

### 7.1 Caching Strategy
- Redis for:
  - Frequently accessed routes
  - Current fare multipliers
  - User session data
  - GTFS static data

### 7.2 Load Balancing
- AWS Application Load Balancer or Google Cloud Load Balancing
- Auto-scaling groups for microservices
- Geographic distribution with CDN

### 7.3 Performance Targets
- API response time: < 200ms (p95)
- Map load time: < 2 seconds
- Real-time updates: < 5 second delay
- 99.9% uptime SLA

## 8. DevOps & Deployment

### 8.1 CI/CD Pipeline
```yaml
# GitHub Actions workflow
name: Deploy
on:
  push:
    branches: [main]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - run: flutter test
      - run: flutter analyze
  
  build:
    needs: test
    steps:
      - run: flutter build appbundle
      - run: flutter build ipa
  
  deploy:
    needs: build
    steps:
      - name: Deploy to Google Play
      - name: Deploy to App Store
      - name: Deploy backend to AWS/GCP
```

### 8.2 Monitoring & Analytics
- **Application Performance**: New Relic, DataDog
- **Error Tracking**: Sentry
- **User Analytics**: Mixpanel, Firebase Analytics
- **Infrastructure**: CloudWatch/Stackdriver

## 9. Development Roadmap

### Phase 1: MVP (3-4 months)
1. Basic Flutter app with trip planning
2. User authentication and profiles
3. Static fare calculation
4. Basic points system
5. Integration with one transit agency

### Phase 2: Enhanced Features (2-3 months)
1. Real-time vehicle tracking
2. Dynamic fare pricing
3. Push notifications
4. Rewards catalog
5. Social features (leaderboards)

### Phase 3: Scale & Optimize (2-3 months)
1. Multi-agency support
2. Advanced analytics dashboard
3. Partner integrations
4. Machine learning for demand prediction
5. Accessibility features

## 10. Technology Decision Matrix

| Component | Option 1 | Option 2 | Recommendation |
|-----------|----------|----------|----------------|
| Backend | Node.js | Python FastAPI | Node.js (better Flutter ecosystem) |
| Database | Firestore | DynamoDB | Firestore (better Flutter SDK) |
| Auth | Firebase Auth | Auth0 | Firebase Auth (integrated ecosystem) |
| Maps | Google Maps | Mapbox | Mapbox (better GTFS support) |
| Analytics | Mixpanel | Firebase Analytics | Mixpanel (better segmentation) |
| Hosting | AWS | Google Cloud | Google Cloud (Flutter synergy) |

## 11. Risk Mitigation

### Technical Risks
- **GTFS Data Quality**: Implement data validation and fallback mechanisms
- **Scalability**: Design with horizontal scaling from day one
- **Third-party Dependencies**: Abstract integrations behind interfaces

### Business Risks
- **Regulatory Compliance**: Engage legal counsel early
- **Transit Agency Adoption**: Build relationships, start with pilot programs
- **User Privacy**: Implement privacy-by-design principles

## 12. Success Metrics

### Technical KPIs
- App crash rate < 0.5%
- API uptime > 99.9%
- Average session duration > 3 minutes
- Daily active users growth rate

### Business KPIs
- User acquisition cost < $5
- Monthly active users retention > 60%
- Average revenue per user (through partnerships)
- Trip completion rate > 90%

## Conclusion

This architecture provides a scalable, secure, and maintainable foundation for SmartFare. The use of Flutter ensures rapid cross-platform development, while the microservices backend allows for independent scaling and evolution of features. The focus on real-time data and gamification aligns with the product vision of making public transit more engaging and cost-effective for riders.