# Qore AI Labs - User Directory

A Flutter application that displays user information with advanced features including search functionality, and interactive contact options.

## 🚀 Features

### Core Functionality
- **📱 User Directory**: Display comprehensive user profiles from JSONPlaceholder API
- **🔍 Smart Search**: Filter users by name, email, company, or username
- **🔄 Pull-to-Refresh**: Manual data refresh with visual feedback
- **📡 Offline Handling**: Graceful error handling for network issues

### Interactive Features
- **📧 Clickable Email**: Open email app with recipient pre-filled
- **📞 Clickable Phone**: Open phone dialer with number pre-filled
- **🌐 Clickable Website**: Open websites in external browser
- **📍 Clickable Coordinates**: Open maps app with user location

### User Experience
- **🎨 Animated Splash Screen**: Professional branding with "QORE AI LABS"
- **📊 Expandable Cards**: Smooth animations for detailed information
- **🎯 Numbered Badges**: Visual user identification
- **📱 Responsive Design**: Optimized for mobile and desktop
- **🌙 Dark Theme**: Modern dark UI with gradient accents

## 🛠️ Technical Architecture

### Project Structure
```
lib/
├── constants/
│   └── app_constants.dart          # Colors, sizes, styles, strings
├── models/
│   └── user.dart                 # User data models
├── services/
│   ├── user_service.dart          # API integration and caching
│   └── connectivity_service.dart  # Network monitoring
├── utils/
│   └── error_utils.dart          # Error handling utilities
├── widgets/
│   ├── expandable_user_card.dart  # User card component
│   └── state_indicators.dart     # Loading/error states
├── screens/
│   └── splash_screen.dart        # Splash screen
└── main.dart                     # App entry point
```

### Key Technologies
- **Flutter**: Modern UI framework with Material 3
- **Dart**: Type-safe programming language
- **HTTP**: RESTful API integration
- **URL Launcher**: External app integration
- **Connectivity Plus**: Network status monitoring

### Data Flow
1. **API Integration**: Fetches from `https://jsonplaceholder.typicode.com/users`
2. **Smart Caching**: 5-minute cache with force refresh option
3. **Lazy Loading**: Fetches all users, displays in batches of 5
4. **Search Filtering**: Real-time filtering across all user fields
5. **Error Handling**: Specific messages for different failure types

## 📦 Installation

### Prerequisites
- Flutter SDK (>= 3.0.0)
- Dart SDK (>= 3.0.0)
- Android Studio / VS Code with Flutter extension

### Setup Instructions
1. **Clone the repository**
   ```bash
   git clone https://github.com/yaspermw/user-display-app.git
   cd user-display-app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   flutter run
   ```

4. **Build for production**
   ```bash
   flutter build apk          # Android
   flutter build ios          # iOS
   flutter build web          # Web
   ```

## 🎯 Usage Guide

### Main Features

#### User Cards
- **Tap to expand**: View detailed user information
- **Click email**: Open default email app
- **Click phone**: Open phone dialer
- **Click website**: Open in browser
- **Click coordinates**: Open maps app

#### Search Functionality
- **Real-time filtering**: As you type, results update instantly
- **Multi-field search**: Name, email, company, username
- **Reset search**: Clear button to show all users



### Navigation Flow
1. **Splash Screen**: 3-second animated introduction
2. **User List**: Main directory with search and filtering
3. **User Details**: Expandable cards with contact options
