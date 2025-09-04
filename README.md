# WeQA FinFlow

A comprehensive financial management Flutter application with expense tracking, budgeting, goal management, investment tracking, and financial calculators.

## Features

### 🏠 Dashboard
- Financial overview with charts and graphs
- AI-powered insights and suggestions
- Quick actions for common tasks
- Recent transactions view

### 💰 Expense Management
- Add, edit, and delete expenses
- Category-based organization
- Receipt upload and storage
- Advanced filtering and search
- Recurring expense support

### 📊 Budgeting
- Set monthly/weekly budgets by category
- Real-time progress tracking
- Budget alerts and notifications
- Visual progress indicators

### 🎯 Goal Tracking
- Create and manage financial goals
- Track progress with contributions
- AI suggestions for faster goal achievement
- Goal milestone notifications

### 📈 Investment Tracking
- Track mutual funds, stocks, SIPs, crypto
- Portfolio performance monitoring
- Returns calculation and analysis
- Investment goal alignment

### 🧮 Financial Calculators
- SIP Calculator
- EMI Calculator
- Retirement Planning Calculator
- Loan Repayment Calculator
- Compound Interest Calculator
- Inflation Impact Calculator

### 🔐 Security & Authentication
- Firebase Authentication
- Google Sign-In
- Apple Sign-In (iOS)
- Biometric authentication support
- Secure data storage

## Tech Stack

- **Framework**: Flutter 3.10+
- **State Management**: Riverpod
- **Backend**: Firebase (Firestore, Auth, Storage, Functions)
- **Charts**: FL Chart, Syncfusion Charts
- **Local Storage**: Hive, SharedPreferences
- **Image Handling**: Image Picker, Image Cropper
- **Notifications**: Firebase Messaging, Local Notifications

## Getting Started

### Prerequisites

- Flutter SDK 3.10 or higher
- Dart SDK 3.0 or higher
- Firebase CLI
- Android Studio / VS Code
- Xcode (for iOS development)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/your-username/weqa-finflow.git
   cd weqa-finflow
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Firebase Setup**
   
   a. Create a new Firebase project at [Firebase Console](https://console.firebase.google.com)
   
   b. Enable the following services:
   - Authentication (Email/Password, Google, Apple)
   - Firestore Database
   - Storage
   - Cloud Functions
   - Cloud Messaging
   - Analytics
   - Crashlytics

   c. Download configuration files:
   - `google-services.json` for Android → `android/app/`
   - `GoogleService-Info.plist` for iOS → `ios/Runner/`
   - Update `lib/core/config/firebase_options.dart` with your config

4. **Configure Firebase Security Rules**
   ```bash
   firebase deploy --only firestore:rules,storage:rules
   ```

5. **Run the application**
   ```bash
   # For development
   flutter run
   
   # For web
   flutter run -d chrome
   
   # For specific platform
   flutter run -d android
   flutter run -d ios
   ```

### Building for Production

#### Android
```bash
flutter build apk --release
# or for app bundle
flutter build appbundle --release
```

#### iOS
```bash
flutter build ios --release
```

#### Web
```bash
flutter build web --release
firebase deploy --only hosting
```

## Project Structure

```
lib/
├── core/
│   ├── config/          # App configuration
│   ├── models/          # Data models
│   ├── router/          # Navigation
│   ├── services/        # Core services
│   └── theme/           # App theming
├── features/
│   ├── auth/            # Authentication
│   ├── dashboard/       # Dashboard & overview
│   ├── expenses/        # Expense management
│   ├── budgets/         # Budget management
│   ├── goals/           # Goal tracking
│   ├── investments/     # Investment tracking
│   ├── calculators/     # Financial calculators
│   └── profile/         # User profile
└── main.dart
```

## Configuration

### Environment Variables
Create a `.env` file in the root directory:
```
FIREBASE_PROJECT_ID=your-project-id
FIREBASE_API_KEY=your-api-key
GOOGLE_SIGN_IN_CLIENT_ID=your-client-id
```

### Firebase Functions
Deploy cloud functions for AI insights:
```bash
cd functions
npm install
firebase deploy --only functions
```

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## Testing

```bash
# Run unit tests
flutter test

# Run integration tests
flutter test integration_test/

# Run with coverage
flutter test --coverage
```

## Deployment

### Play Store (Android)
1. Build signed APK/AAB
2. Upload to Google Play Console
3. Configure store listing and pricing
4. Submit for review

### App Store (iOS)
1. Build and archive in Xcode
2. Upload to App Store Connect
3. Configure app information
4. Submit for review

### Web Hosting
```bash
flutter build web --release
firebase deploy --only hosting
```

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Support

For support and questions:
- Email: support@weqafinflow.com
- GitHub Issues: [Create an issue](https://github.com/your-username/weqa-finflow/issues)

## Acknowledgments

- Flutter team for the amazing framework
- Firebase for backend services
- Community contributors and testers

---

**WeQA FinFlow** - Your comprehensive financial management companion 💰📊🎯