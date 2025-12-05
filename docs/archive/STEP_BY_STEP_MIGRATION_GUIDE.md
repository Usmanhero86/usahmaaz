# Step-by-Step Migration Guide: Your First Controller

This guide walks you through migrating your first controller from GetX to Provider. We'll use the **NavigationController** as it's the simplest one to start with.

---

## Step 1: Add Provider Dependency

### 1.1 Update pubspec.yaml

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # Add this line
  provider: ^6.1.1
  
  # Keep these for now (we'll remove get later)
  get: ^4.7.2
  get_storage: ^2.1.1
```

### 1.2 Install the package

```bash
flutter pub get
```

---

## Step 2: Create the Provider

### 2.1 Create providers folder

Create a new folder: `lib/providers/`

### 2.2 Create navigation_provider.dart

Create file: `lib/providers/navigation_provider.dart`

```dart
import 'package:flutter/material.dart';
import '../features/authentication/personalisation/screens/settings/settings_screen.dart';
import '../features/shop/screens/home/home_screen.dart';
import '../features/shop/screens/store/store_screen.dart';
import '../features/shop/screens/wishlist/wishlist_screen.dart';

class NavigationProvider extends ChangeNotifier {
  // Private variable (no .obs needed)
  int _selectedIndex = 0;

  // Getter for selected index
  int get selectedIndex => _selectedIndex;

  // List of screens
  final List<Widget> screens = [
    HomeScreen(),
    StoreScreen(),
    WishlistScreen(),
    SettingsScreen(),
  ];

  // Method to update selected index
  void updateIndex(int index) {
    _selectedIndex = index;
    notifyListeners(); // This triggers UI rebuild
  }

  // Get current screen
  Widget get currentScreen => screens[_selectedIndex];
}
```

**Key Changes:**
- `GetxController` → `ChangeNotifier`
- `Rx<int> selectedIndex = 0.obs` → `int _selectedIndex = 0`
- Added `notifyListeners()` to trigger UI updates
- No `Get.find()` static instance needed

---

## Step 3: Set Up MultiProvider

### 3.1 Update main.dart

```dart
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:provider/provider.dart'; // Add this import
import 'package:usahmaaz/config/environment.dart';
import 'package:usahmaaz/services/logging_service.dart';
import 'package:usahmaaz/utils/constants/colors.dart';
import 'package:usahmaaz/utils/theme/custom_theme/theme.dart';
import 'package:usahmaaz/features/authentication/screens/onboarding.dart';
import 'package:usahmaaz/features/authentication/screens/login/login_screen.dart';
import 'bindings/general_bindings.dart';
import 'providers/navigation_provider.dart'; // Add this import

void main() async {
  final WidgetsBinding widgetsBinding =
      WidgetsFlutterBinding.ensureInitialized();

  await GetStorage.init();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  LoggingService.info(
    'App initialized - Environment: ${Environment.isProduction ? "Production" : "Development"}',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FlutterNativeSplash.remove();
    });

    // Wrap with MultiProvider
    return MultiProvider(
      providers: [
        // Add your first provider here
        ChangeNotifierProvider(create: (_) => NavigationProvider()),
        
        // We'll add more providers later as we migrate
        // ChangeNotifierProvider(create: (_) => CartProvider()),
        // ChangeNotifierProvider(create: (_) => HomeProvider()),
        // etc.
      ],
      child: GetMaterialApp( // Keep GetMaterialApp for now
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.system,
        theme: UAppTheme.lightTheme,
        darkTheme: UAppTheme.darkTheme,
        initialBinding: GeneralBindings(), // Keep this for now
        home: const AppStartupScreen(),
      ),
    );
  }
}

// Rest of the code stays the same...
```

---

## Step 4: Update the Navigation Menu

### 4.1 Update navigation_menu.dart

Replace the entire file with:

```dart
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart'; // Add this import
import 'package:usahmaaz/utils/constants/colors.dart';
import 'package:usahmaaz/utils/helpers/helper_functions.dart';
import 'features/authentication/personalisation/screens/settings/settings_screen.dart';
import 'features/shop/screens/home/home_screen.dart';
import 'features/shop/screens/store/store_screen.dart';
import 'features/shop/screens/wishlist/wishlist_screen.dart';
import 'providers/navigation_provider.dart'; // Add this import

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final darkMode = UHelperFunctions.isDarkMode(context);
    
    return Scaffold(
      // Use Consumer to listen to NavigationProvider changes
      body: Consumer<NavigationProvider>(
        builder: (context, navigationProvider, child) {
          return navigationProvider.currentScreen;
        },
      ),
      bottomNavigationBar: Consumer<NavigationProvider>(
        builder: (context, navigationProvider, child) {
          return NavigationBar(
            height: 80,
            elevation: 0,
            backgroundColor: darkMode ? UColors.black : UColors.white,
            indicatorColor: darkMode
                ? UColors.white.withValues(alpha: 0.1)
                : UColors.black.withValues(alpha: 0.1),
            selectedIndex: navigationProvider.selectedIndex,
            onDestinationSelected: (index) {
              navigationProvider.updateIndex(index);
            },
            destinations: [
              NavigationDestination(icon: Icon(Iconsax.home), label: 'Home'),
              NavigationDestination(icon: Icon(Iconsax.shop), label: 'Store'),
              NavigationDestination(icon: Icon(Iconsax.heart), label: 'WishList'),
              NavigationDestination(icon: Icon(Iconsax.user), label: 'Profile'),
            ],
          );
        },
      ),
    );
  }
}

// Remove the old NavigationController class completely
```

**Key Changes:**
- Removed `Get.put(NavigationController())`
- Removed `Obx()` widgets
- Added `Consumer<NavigationProvider>` for reactive updates
- Removed the old `NavigationController` class

---

## Step 5: Test the Migration

### 5.1 Run the app

```bash
flutter run
```

### 5.2 Test navigation

1. Tap on each bottom navigation item
2. Verify screens change correctly
3. Check that selected indicator updates
4. Test in both light and dark mode

### 5.3 Check for errors

```bash
flutter analyze
```

---

## Step 6: Verify Everything Works

### Checklist:
- [ ] App launches without errors
- [ ] Bottom navigation works
- [ ] Screen transitions are smooth
- [ ] Selected tab indicator updates
- [ ] No console errors
- [ ] Dark mode works correctly

---

## Step 7: Alternative - Using Selector (Optional Optimization)

If you want better performance, use `Selector` instead of `Consumer`:

```dart
class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final darkMode = UHelperFunctions.isDarkMode(context);
    
    return Scaffold(
      // Selector only rebuilds when currentScreen changes
      body: Selector<NavigationProvider, Widget>(
        selector: (context, provider) => provider.currentScreen,
        builder: (context, currentScreen, child) {
          return currentScreen;
        },
      ),
      // Selector only rebuilds when selectedIndex changes
      bottomNavigationBar: Selector<NavigationProvider, int>(
        selector: (context, provider) => provider.selectedIndex,
        builder: (context, selectedIndex, child) {
          return NavigationBar(
            height: 80,
            elevation: 0,
            backgroundColor: darkMode ? UColors.black : UColors.white,
            indicatorColor: darkMode
                ? UColors.white.withValues(alpha: 0.1)
                : UColors.black.withValues(alpha: 0.1),
            selectedIndex: selectedIndex,
            onDestinationSelected: (index) {
              // Use context.read() for actions that don't need to listen
              context.read<NavigationProvider>().updateIndex(index);
            },
            destinations: [
              NavigationDestination(icon: Icon(Iconsax.home), label: 'Home'),
              NavigationDestination(icon: Icon(Iconsax.shop), label: 'Store'),
              NavigationDestination(icon: Icon(Iconsax.heart), label: 'WishList'),
              NavigationDestination(icon: Icon(Iconsax.user), label: 'Profile'),
            ],
          );
        },
      ),
    );
  }
}
```

**Benefits of Selector:**
- Only rebuilds when specific value changes
- Better performance for complex widgets
- More granular control over rebuilds

---

## Common Issues & Solutions

### Issue 1: "Could not find the correct Provider"

**Error:**
```
Error: Could not find the correct Provider<NavigationProvider> above this NavigationMenu Widget
```

**Solution:**
Make sure `MultiProvider` is above `NavigationMenu` in the widget tree. Check that you added the provider in `main.dart`.

### Issue 2: "The method 'notifyListeners' isn't defined"

**Error:**
```
The method 'notifyListeners' isn't defined for the type 'NavigationProvider'
```

**Solution:**
Make sure your provider extends `ChangeNotifier`:
```dart
class NavigationProvider extends ChangeNotifier { ... }
```

### Issue 3: UI not updating

**Problem:**
Changed the index but UI doesn't update.

**Solution:**
Make sure you're calling `notifyListeners()` after changing state:
```dart
void updateIndex(int index) {
  _selectedIndex = index;
  notifyListeners(); // Don't forget this!
}
```

### Issue 4: "context.read() not found"

**Error:**
```
The method 'read' isn't defined for the type 'BuildContext'
```

**Solution:**
Import provider package:
```dart
import 'package:provider/provider.dart';
```

---

## Next Steps

Congratulations! You've successfully migrated your first controller. 🎉

### What to migrate next:

1. **CartController** (Medium complexity)
   - Good practice for lists and computed properties
   - See `MIGRATION_EXAMPLE.md` for detailed guide

2. **HomeController** (Medium complexity)
   - Practice with API calls and async operations

3. **LoginController** (Higher complexity)
   - Practice with forms and navigation

4. **ProductController** (Higher complexity)
   - Practice with complex state and filtering

### Tips for next migrations:

- Migrate one controller at a time
- Test thoroughly after each migration
- Keep GetX and Provider running side-by-side during transition
- Remove GetX only after all controllers are migrated
- Use `Consumer` for simple cases, `Selector` for optimization

---

## Quick Reference

### GetX → Provider Cheat Sheet

| GetX | Provider |
|------|----------|
| `extends GetxController` | `extends ChangeNotifier` |
| `var count = 0.obs;` | `int _count = 0;` + getter |
| `count.value++` | `_count++; notifyListeners();` |
| `Obx(() => Text('$count'))` | `Consumer<T>((ctx, provider, _) => Text('${provider.count}'))` |
| `Get.put(Controller())` | `ChangeNotifierProvider(create: (_) => Provider())` |
| `Get.find<Controller>()` | `context.read<Provider>()` or `Provider.of<T>(context, listen: false)` |
| `Get.to(() => Screen())` | `Navigator.push(context, MaterialPageRoute(builder: (_) => Screen()))` |

---

**Need help? Check the other migration documents or ask questions!**
