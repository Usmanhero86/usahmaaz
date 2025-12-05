# USAHMAAZ E-Commerce Application

A modern, full-featured e-commerce mobile and web application built with Flutter, featuring a complete admin panel for product and brand management.

![Flutter](https://img.shields.io/badge/Flutter-3.38.3-blue)
![Dart](https://img.shields.io/badge/Dart-3.9.2-blue)
![Provider](https://img.shields.io/badge/State%20Management-Provider-green)
![License](https://img.shields.io/badge/License-MIT-yellow)

## ✨ Features

### 🛍️ Customer Features
- **Authentication**
  - Beautiful onboarding screens with auto-scroll
  - Email/Password authentication
  - Password recovery
  - Profile management with image upload

- **Shopping Experience**
  - Browse products by categories and brands
  - Advanced product search and filtering
  - Product details with multiple images and variants
  - Shopping cart with quantity management
  - Wishlist/Favorites
  - Secure checkout process
  - Order tracking and history
  - Product reviews and ratings

- **User Interface**
  - Modern, intuitive design
  - Dark mode support
  - Smooth animations with Lottie
  - Responsive layout for all screen sizes
  - Bottom navigation for easy access

### 👨‍💼 Admin Features
- Secure admin authentication
- Product management (Create, Read, Update, Delete)
- Brand management (Create, Read, Update, Delete)
- Dashboard with analytics
- Image upload with Cloudinary integration
- Admin profile management

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.38.3 or higher
- Dart SDK 3.9.2 or higher
- Android Studio / VS Code
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/usahmaaz.git
   cd usahmaaz
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure environment**
   - Copy `.env.example` to `.env`
   - Update API endpoints and keys

4. **Run the app**
   ```bash
   # Run on connected device
   flutter run

   # Run on specific platform
   flutter run -d windows
   flutter run -d android
   flutter run -d chrome
   ```

## 📱 Supported Platforms

- ✅ Android (API 29+)
- ✅ iOS (iOS 12+)
- ✅ Windows Desktop
- ✅ Web (Chrome, Edge, Safari)
- ✅ Linux
- ✅ macOS

## 🏗️ Architecture

### State Management
This project uses **Provider** for state management, following clean architecture principles.

```
lib/
├── providers/          # State management
├── services/           # Business logic
├── features/           # Feature modules
│   ├── admin/         # Admin panel
│   ├── authentication/# Auth flows
│   └── shop/          # Shopping features
├── common/            # Shared widgets
└── utils/             # Utilities
```

### Key Providers
- `CartProvider` - Shopping cart management
- `FavoriteProvider` - Wishlist management
- `ProductProvider` - Product data and operations
- `LoginProvider` - Authentication
- `NavigationProvider` - App navigation

### Services
- `ApiService` - HTTP client and API calls
- `AuthService` - Authentication logic
- `CacheService` - Data caching
- `CloudinaryService` - Image uploads
- `LoggingService` - App logging

## 📦 Dependencies

### Core
- **provider** (^6.1.1) - State management
- **http** (^1.4.0) - HTTP client
- **get_storage** (^2.1.1) - Local storage

### UI/UX
- **iconsax** (^0.0.8) - Beautiful icons
- **lottie** - Animations
- **carousel_slider** - Image carousels
- **flutter_rating_bar** - Rating widgets

### Media
- **cloudinary_flutter** (^1.0.0) - Image management
- **image_picker** - Image selection

### Utilities
- **logger** (^2.5.0) - Logging
- **intl** (^0.20.2) - Internationalization
- **connectivity_plus** - Network status

## 🧪 Testing

Run tests with:
```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage

# Run specific test file
flutter test test/providers/cart_provider_test.dart
```

### Test Coverage
- Widget tests for UI components
- Unit tests for providers
- Unit tests for services

## 🔧 Development

### Code Analysis
```bash
# Run analyzer
flutter analyze

# Fix formatting
flutter format lib/

# Check for outdated packages
flutter pub outdated
```

### Building

```bash
# Build APK
flutter build apk --release

# Build App Bundle
flutter build appbundle --release

# Build Windows
flutter build windows --release

# Build Web
flutter build web --release
```

## 📚 Documentation

- [Project Analysis](PROJECT_ANALYSIS.md) - Comprehensive project overview
- [API Documentation](API_DOCUMENTATION.md) - API endpoints and usage
- [Quick Start](QUICK_START.md) - Quick start guide
- [Quick Reference](QUICK_REFERENCE.md) - Quick reference guide

## 🎨 Screenshots

[Add screenshots here]

## 🔐 Security

- Token-based authentication
- Secure local storage
- Input validation
- Error handling
- HTTPS communication

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

### Code Style
- Follow [Dart Style Guide](https://dart.dev/guides/language/effective-dart/style)
- Use meaningful variable names
- Add comments for complex logic
- Write tests for new features

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👥 Authors

- **Your Name** - *Initial work* - [YourGitHub](https://github.com/yourusername)

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Provider package maintainers
- All contributors and supporters

## 📞 Support

For support, email support@usahmaaz.com or join our Slack channel.

## 🗺️ Roadmap

### Version 1.1
- [ ] Push notifications
- [ ] Social authentication (Google, Facebook)
- [ ] Payment gateway integration
- [ ] Multi-language support

### Version 1.2
- [ ] Offline mode
- [ ] Deep linking
- [ ] Analytics dashboard
- [ ] Referral system

### Version 2.0
- [ ] Live chat support
- [ ] AR product preview
- [ ] Voice search
- [ ] AI-powered recommendations

---

**Made with ❤️ using Flutter**

**Last Updated:** December 5, 2025  
**Status:** ✅ Production Ready
