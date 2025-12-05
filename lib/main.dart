import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get_storage/get_storage.dart';
import 'package:provider/provider.dart';
import 'package:usahmaaz/config/environment.dart';
import 'package:usahmaaz/services/logging_service.dart';
import 'package:usahmaaz/services/navigation_service.dart';
import 'package:usahmaaz/services/api_service.dart';
import 'package:usahmaaz/utils/constants/colors.dart';
import 'package:usahmaaz/utils/theme/custom_theme/theme.dart';
import 'package:usahmaaz/features/authentication/screens/onboarding.dart';
import 'package:usahmaaz/features/authentication/screens/login/login_screen.dart';

// Import all providers
import 'providers/navigation_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/favorite_provider.dart';
import 'providers/product_provider.dart';
import 'providers/product_attribute_provider.dart';
import 'providers/product_image_provider.dart';
import 'providers/order_provider.dart';
import 'providers/home_provider.dart';
import 'providers/onboarding_provider.dart';
import 'providers/login_provider.dart';
import 'providers/signup_provider.dart';
import 'providers/profile_provider.dart';
import 'providers/address_provider.dart';
import 'providers/admin_auth_provider.dart';
import 'providers/admin_product_provider.dart';
import 'providers/admin_brand_provider.dart';

void main() async {
  final WidgetsBinding widgetsBinding =
      WidgetsFlutterBinding.ensureInitialized();

  // Init local Storage
  await GetStorage.init();

  // Await Native Splash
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
    // Remove splash screen when app is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FlutterNativeSplash.remove();
    });

    // Create services
    final apiService = ApiService();

    return MultiProvider(
      providers: [
        // Core services
        Provider<ApiService>.value(value: apiService),

        // Navigation
        ChangeNotifierProvider(create: (_) => NavigationProvider()),

        // Shop providers
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => FavoriteProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider(apiService)),
        ChangeNotifierProvider(create: (_) => ProductAttributeProvider()),
        ChangeNotifierProvider(create: (_) => ProductImageProvider()),
        ChangeNotifierProvider(create: (_) => OrderProvider(apiService)),
        ChangeNotifierProvider(create: (_) => HomeProvider(apiService)),

        // Authentication providers
        ChangeNotifierProvider(create: (_) => OnBoardingProvider()),
        ChangeNotifierProvider(create: (_) => LoginProvider(apiService)),
        ChangeNotifierProvider(create: (_) => SignupProvider(apiService)),
        ChangeNotifierProvider(create: (_) => ProfileProvider(apiService)),
        ChangeNotifierProvider(create: (_) => AddressProvider()),

        // Admin providers
        ChangeNotifierProvider(create: (_) => AdminAuthProvider()),
        ChangeNotifierProvider(create: (_) => AdminProductProvider()),
        ChangeNotifierProvider(create: (_) => AdminBrandProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.system,
        theme: UAppTheme.lightTheme,
        darkTheme: UAppTheme.darkTheme,
        navigatorKey: NavigationService().navigatorKey,
        home: const AppStartupScreen(),
      ),
    );
  }
}

class AppStartupScreen extends StatefulWidget {
  const AppStartupScreen({super.key});

  @override
  State<AppStartupScreen> createState() => _AppStartupScreenState();
}

class _AppStartupScreenState extends State<AppStartupScreen> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    final storage = GetStorage();
    final isFirstTime = storage.read('isFirstTime') ?? true;

    // Initialize providers
    if (mounted) {
      context.read<ProductProvider>().fetchProducts();
      context.read<ProductProvider>().fetchBrands();
      context.read<HomeProvider>().fetchPromoBannersFromBrands();
    }

    await Future.delayed(const Duration(milliseconds: 500));

    if (!mounted) return;

    if (isFirstTime) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const OnboardingScreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: UColors.primaryColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            CircularProgressIndicator(color: Colors.white),
            SizedBox(height: 20),
            Text(
              'USAHMAAZ',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
