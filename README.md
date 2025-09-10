# Google Reviews MVP - Flutter App

A Flutter mobile application that reimagines Google Reviews as a CRUD MVP. This app allows users to search for businesses, view detailed information, read and write reviews, and access original Google Reviews through a webview.

## Features

### 🔐 Authentication
- Email-based login and registration
- Persistent authentication using SharedPreferences
- User profile management

### 🔍 Business Search
- Search for businesses by name, category, or location
- Real-time search results with pagination
- Quick action buttons for popular categories
- Nearby businesses discovery (placeholder)

### 📱 Business Details
- Comprehensive business information display
- Contact details (phone, website, address)
- Interactive maps integration
- Business categories and ratings

### ⭐ Reviews System
- View business reviews with filtering options
- Add new reviews with ratings and comments
- Edit and delete user's own reviews
- Sort reviews by date and rating
- Filter reviews by rating range

### 🌐 Google Integration
- "See on Google" button for each business
- WebView integration to display original Google Reviews
- External browser support

## Tech Stack

- **Framework**: Flutter 3.5.4+
- **State Management**: Provider pattern
- **Local Storage**: SharedPreferences
- **WebView**: webview_flutter
- **URL Launcher**: url_launcher
- **Image Caching**: cached_network_image
- **Date Formatting**: intl
- **Code Quality**: Flutter Lints with zero warnings/errors

## Project Structure

```
lib/
├── config/                # App configuration
│   └── api_config.dart
├── models/                # Data models
│   ├── business.dart
│   ├── review.dart
│   ├── user.dart
│   └── search_result.dart
├── services/              # Business logic services
│   ├── auth_service.dart
│   ├── clean_business_service.dart
│   ├── clean_review_service.dart
│   └── business_service.dart
├── providers/             # State management
│   ├── auth_provider.dart
│   ├── business_provider.dart
│   └── review_provider.dart
├── screens/               # UI screens
│   ├── auth/
│   │   ├── login_screen.dart
│   │   └── register_screen.dart
│   ├── home/
│   │   └── landing_screen.dart
│   ├── search/
│   │   └── search_results_screen.dart
│   ├── business/
│   │   ├── business_detail_screen.dart
│   │   └── widgets/
│   │       ├── review_card.dart
│   │       ├── review_filters.dart
│   │       └── add_review_dialog.dart
│   └── webview/
│       └── google_reviews_webview.dart
└── main.dart              # App entry point
```

## Getting Started

### Prerequisites

- Flutter SDK (3.5.4 or higher)
- Dart SDK (3.5.4 or higher)
- Android Studio / VS Code with Flutter extensions
- Android device/emulator or iOS device/simulator

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd task
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Platform-Specific Setup

#### Android
- Minimum SDK version: 21
- Target SDK version: 34
- No additional configuration required

#### iOS
- Minimum iOS version: 11.0
- Add the following to `ios/Runner/Info.plist` for webview support:
  ```xml
  <key>NSAppTransportSecurity</key>
  <dict>
    <key>NSAllowsArbitraryLoads</key>
    <true/>
  </dict>
  ```

## Usage

### Authentication
1. Launch the app
2. Register a new account or login with existing credentials
3. The app will remember your login state

### Searching Businesses
1. On the home screen, enter a search term in the search bar
2. Tap "Search" or press Enter
3. Browse through the search results
4. Tap on any business to view details

### Viewing Business Details
1. From search results, tap on a business card
2. View comprehensive business information
3. Scroll down to see reviews
4. Use filters to sort and filter reviews

### Adding Reviews
1. Navigate to a business detail page
2. Tap "Add Review" button
3. Rate the business (1-5 stars)
4. Write your review comment
5. Tap "Submit Review"

### Accessing Google Reviews
1. On any business detail page
2. Tap "See on Google" button
3. View original Google Reviews in the integrated webview
4. Use the refresh or external browser buttons as needed

## Data & Architecture

### Mock Data System
The app uses a sophisticated mock data system designed for demonstration and development:

- **8 Curated Business Listings**: Realistic restaurants, cafes, and food establishments
- **Comprehensive Review System**: 8+ detailed reviews with ratings, comments, and user profiles
- **Realistic Data**: High-quality images, proper addresses, phone numbers, and websites
- **Configurable Delays**: Simulates real API response times for better UX testing

### Clean Architecture
Following senior Flutter engineering best practices:

- **Separation of Concerns**: Models, Services, Providers, and UI are clearly separated
- **Error Handling**: Custom exceptions with proper error messages and validation
- **Type Safety**: Strong typing throughout the application with null safety
- **Performance**: Optimized with const constructors, efficient rendering, and proper state management
- **Code Quality**: Zero linter warnings/errors, consistent naming conventions
- **Maintainability**: Clean, readable code with comprehensive documentation

### Service Layer
- **CleanBusinessService**: Handles all business-related operations
- **CleanReviewService**: Manages review CRUD operations with validation
- **AuthService**: Handles authentication and user management

### Configuration
All app constants are centralized in `lib/config/api_config.dart`:
- UI constants (padding, border radius, card elevation, etc.)
- Validation rules (min/max review length, search length)
- Performance settings (mock delays, pagination limits)
- App metadata (name, version, etc.)

## Customization

### Theming
The app uses Material Design 3 with a blue color scheme. To customize:

1. Update the `ColorScheme` in `main.dart`
2. Modify theme properties in the `ThemeData` configuration
3. Update individual widget themes as needed

### Mock Data
To modify the sample data:

1. Edit the mock data arrays in `clean_business_service.dart` and `clean_review_service.dart`
2. Update business categories and sample reviews
3. Modify image URLs to use your preferred sources
4. Adjust validation rules in `api_config.dart` if needed

## Testing

### Running Tests
```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/widget_test.dart
```

### Test Coverage
```bash
# Generate coverage report
flutter test --coverage
```



