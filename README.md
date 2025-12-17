# Twitter Bookmark App

A modern Flutter application for managing Twitter bookmarks with clean architecture and best practices.

## 📋 Overview

This project is a full-featured mobile application that allows users to manage their Twitter bookmarks efficiently. Built with Flutter using Clean Architecture principles, MVVM pattern, and functional programming concepts.

## ✨ Features

### Authentication
- ✅ User registration with email verification
- ✅ Secure login with JWT authentication
- ✅ Email verification with 6-digit code
- ✅ Token-based session management
- ✅ Secure storage for sensitive data

### Bookmark Management
- ✅ View all bookmarks in a clean list
- ✅ Search bookmarks by content
- ✅ Filter by categories
- ✅ Delete bookmarks
- ✅ Category management
- ✅ Pull-to-refresh functionality
- ✅ Infinite scroll pagination

### Code Quality
- ✅ Clean Architecture with MVVM pattern
- ✅ Comprehensive error handling with FPDart
- ✅ Unit tests with high coverage
- ✅ Type-safe API integration
- ✅ Professional UI/UX design

## 🏗️ Architecture

This project follows **Clean Architecture** principles with clear separation of concerns:

### Architecture Layers

```
┌─────────────────────────────────────────────────────────┐
│                  Presentation Layer                     │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐ │
│  │   Screens    │  │   Providers  │  │   Widgets    │ │
│  └──────────────┘  └──────────────┘  └──────────────┘ │
└────────────────────────┬────────────────────────────────┘
                         │ Uses
┌────────────────────────▼────────────────────────────────┐
│                    Domain Layer                         │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐ │
│  │   Entities   │  │  Use Cases   │  │ Repositories │ │
│  │              │  │              │  │ (Interfaces) │ │
│  └──────────────┘  └──────────────┘  └──────────────┘ │
└────────────────────────┬────────────────────────────────┘
                         │ Implements
┌────────────────────────▼────────────────────────────────┐
│                     Data Layer                          │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐ │
│  │    Models    │  │ Data Sources │  │ Repositories │ │
│  │              │  │              │  │    (Impl)    │ │
│  └──────────────┘  └──────────────┘  └──────────────┘ │
└─────────────────────────────────────────────────────────┘
```

### Design Patterns

- **MVVM (Model-View-ViewModel)**: For presentation layer state management
- **Repository Pattern**: Abstract data sources from business logic
- **Use Case Pattern**: Single responsibility for each business operation
- **Dependency Injection**: Using GetIt service locator
- **Either Pattern**: Functional error handling with FPDart

### Project Structure

```
lib/
├── core/                    # Shared utilities and configurations
│   ├── constants/          # API endpoints, app constants
│   ├── di/                 # Dependency injection setup
│   ├── error/              # Custom exceptions and failures
│   ├── network/            # HTTP client configuration
│   ├── router/             # App navigation
│   ├── storage/            # Secure local storage
│   └── utils/              # Validators, helpers
│
├── data/                    # Data layer
│   ├── datasources/        # Remote & local data sources
│   ├── models/             # Data models with JSON serialization
│   └── repositories/       # Repository implementations
│
├── domain/                  # Domain layer
│   ├── entities/           # Business entities
│   ├── repositories/       # Repository interfaces
│   └── usecases/           # Business logic use cases
│
└── presentation/            # Presentation layer
    ├── providers/          # State management (ChangeNotifier)
    ├── screens/            # UI screens
    └── widgets/            # Reusable widgets
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (>=3.0.0)
- Dart SDK (>=3.0.0)
- iOS Simulator / Android Emulator / Physical Device
- Backend API running (see [API.md](API.md))

### Installation

1. **Clone the repository**
```bash
git clone <repository-url>
cd twitter_bookmark_app
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Generate code files**
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

4. **Configure API endpoint**

Edit `lib/core/constants/api_constants.dart`:
```dart
static const String baseUrl = 'http://localhost:8080/api';  // For local development
// or
static const String baseUrl = 'https://your-api-url.com/api';  // For production
```

**Important:**
- For **iOS Simulator**: Use `http://localhost:PORT/api`
- For **Android Emulator**: Use `http://10.0.2.2:PORT/api`
- For **Physical Device**: Use your computer's local IP (e.g., `http://192.168.1.100:PORT/api`)

5. **Run the app**
```bash
flutter run
```

### Running Tests

```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage

# View coverage report
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

## 📦 Tech Stack

### Core Dependencies
- **[Flutter](https://flutter.dev/)** - UI framework
- **[Dart](https://dart.dev/)** - Programming language

### State Management & Architecture
- **[Provider](https://pub.dev/packages/provider)** - State management with MVVM pattern
- **[GetIt](https://pub.dev/packages/get_it)** - Service locator for dependency injection
- **[FPDart](https://pub.dev/packages/fpdart)** - Functional programming (Either, Option, Task)

### Navigation & Routing
- **[GoRouter](https://pub.dev/packages/go_router)** - Declarative routing

### Networking & Storage
- **[Dio](https://pub.dev/packages/dio)** - HTTP client with interceptors
- **[flutter_secure_storage](https://pub.dev/packages/flutter_secure_storage)** - Secure token storage

### Code Generation
- **[json_serializable](https://pub.dev/packages/json_serializable)** - JSON serialization
- **[freezed](https://pub.dev/packages/freezed)** - Code generation for immutable classes
- **[build_runner](https://pub.dev/packages/build_runner)** - Code generation tool

### Development & Testing
- **[flutter_test](https://api.flutter.dev/flutter/flutter_test/flutter_test-library.html)** - Testing framework
- **[mockito](https://pub.dev/packages/mockito)** - Mocking library for tests
- **[equatable](https://pub.dev/packages/equatable)** - Value equality

### UI & Utilities
- **[intl](https://pub.dev/packages/intl)** - Internationalization and date formatting
- **[google_sign_in](https://pub.dev/packages/google_sign_in)** - Google OAuth integration

## 📚 Documentation

Comprehensive documentation is available to help you understand and work with this project:

| Document | Description |
|----------|-------------|
| **[PROJECT_DOCUMENTATION.md](PROJECT_DOCUMENTATION.md)** | Complete architecture documentation, best practices, and development guidelines |
| **[ARCHITECTURE_GUIDE.md](ARCHITECTURE_GUIDE.md)** | File-by-file explanation of the entire project structure (1700+ lines) |
| **[FPDART_GUIDE.md](FPDART_GUIDE.md)** | Complete guide to functional programming with FPDart and Either pattern |
| **[DEBUG_GUIDE.md](DEBUG_GUIDE.md)** | Troubleshooting guide with common issues and solutions |
| **[API.md](API.md)** | Backend API documentation with all endpoints |
| **[CHANGELOG.md](CHANGELOG.md)** | Version history and migration guides |

## 🧪 Testing

This project includes comprehensive unit tests with high coverage:

### Test Coverage
- ✅ **Use Cases**: All business logic tested with success and failure scenarios
- ✅ **Repositories**: Data layer operations with mock data sources
- ✅ **Validators**: Email, password, and form validation logic
- ✅ **Utilities**: Helper functions and formatters

### Running Tests
```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/domain/usecases/auth/sign_in_usecase_test.dart

# Run with coverage
flutter test --coverage
```

### Test Structure
```
test/
├── core/
│   └── utils/              # Validator tests
├── data/
│   └── repositories/       # Repository implementation tests
└── domain/
    └── usecases/           # Use case tests
```

## 🔐 Error Handling

This app uses **FPDart's Either type** for type-safe error handling:

### Three-Layer Error Handling

1. **Data Layer** → Throws `Exceptions`
   ```dart
   throw NetworkException(message: 'No internet connection');
   ```

2. **Repository Layer** → Returns `Either<Failure, Success>`
   ```dart
   return Left(NetworkFailure(message: e.message));  // Error
   return Right(bookmarks);  // Success
   ```

3. **Presentation Layer** → Maps failures to user messages
   ```dart
   result.fold(
     (failure) => showError(failure.message),
     (data) => updateUI(data),
   );
   ```

### Benefits
- ✅ No runtime exceptions for business logic errors
- ✅ Forces developers to handle both success and error cases
- ✅ Type-safe and compile-time checked
- ✅ Clear error propagation through layers

## 🎨 UI Screens

### Authentication Flow
1. **Splash Screen** - Initial app loading and auth check
2. **Sign Up Screen** - User registration with email, password, full name
3. **Verify Email Screen** - 6-digit verification code input
4. **Sign In Screen** - Login with email and password

### Main App
5. **Bookmarks Screen** - List, search, filter, and manage bookmarks

## 🔒 Security Features

- 🔐 **JWT Authentication**: Token-based secure authentication
- 🔐 **Secure Storage**: Platform-specific encrypted storage for tokens
- 🔐 **Auto Token Refresh**: Automatic token attachment to requests
- 🔐 **Unauthorized Handling**: Proper logout on token expiration
- 🔐 **No Logs**: Sensitive data never logged in production

## 🚀 Key Features Implementation

### Email Verification Flow
```
User Sign Up → Email Sent → Verify Code → Account Activated → Sign In
```

### Bookmark Management
```
Load Bookmarks → Display List → Search/Filter → Delete/Update
      ↓
Pull to Refresh / Infinite Scroll
```

### State Management Flow
```
UI Event → Provider → UseCase → Repository → Data Source
                ↓
              State Update → UI Rebuild
```

## 🤝 Contributing

Contributions are welcome! Please follow these guidelines:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Follow the existing code style and architecture
4. Write tests for new features
5. Update documentation if needed
6. Commit your changes (`git commit -m 'Add amazing feature'`)
7. Push to the branch (`git push origin feature/amazing-feature`)
8. Open a Pull Request

### Code Style
- Follow [Effective Dart](https://dart.dev/guides/language/effective-dart) guidelines
- Use meaningful variable and function names
- Add comments for complex logic
- Keep functions small and focused
- Write tests for all business logic

## 📝 Project Status

- ✅ Authentication (Sign Up, Sign In, Verify Email, Logout)
- ✅ Bookmark Management (List, Search, Filter, Delete)
- ✅ Category Filtering
- ✅ Error Handling & Validation
- ✅ Unit Tests
- ⏳ Google OAuth Integration (Planned)
- ⏳ Bookmark Categories CRUD (Planned)
- ⏳ Dark Mode Support (Planned)

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 👨‍💻 Author

[Your Name]

## 🙏 Acknowledgments

- Backend API documentation provided
- Built with Flutter and Clean Architecture principles
- Inspired by Twitter's bookmark feature
