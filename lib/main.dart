import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/theme_provider.dart';
import 'providers/auth_provider.dart';
import 'providers/product_provider.dart';
import 'providers/customer_provider.dart';
import 'screens/auth/splash_screen.dart';
import 'utils/theme_constants.dart';

/// Entry point of the Stockify Smart Inventory & POS application.
// main function where the app starts
// the main function starts the app and sets up all our providers for state management
void main() {
  // Ensure that Flutter binding is initialized. This is required because we run
  // asynchronous initialization code (like SharedPreferences and SQLite) before calling runApp.
  WidgetsFlutterBinding.ensureInitialized();
  
  runApp(
    // MultiProvider is used to register all state management classes at the root of the widget tree.
    // This allows any descendant widget in the app to access, listen to, and trigger changes
    // in these provider classes.
    MultiProvider(
      providers: [
        // Manages light mode, dark mode, and saves preferences to SharedPreferences.
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        // Manages login sessions, authentication states, and mock user validation.
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        // Handles inventory product CRUD, searching, category filters, and low-stock alerts.
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        // Manages customer registries, purchase metrics, and detailed customer histories.
        ChangeNotifierProvider(create: (_) => CustomerProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

/// The root Widget of the application that sets up themes, titles, and routing.
// making a class here
// this is the root widget of the application that sets the theme and opening screen
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // overriding the default behaviour
  @override
  // building the ui screen here
Widget build(BuildContext context) {
    // Listen to the ThemeProvider to dynamically adjust theme modes (Light vs Dark).
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      title: 'Stockify Smart Inventory',
      // Disable the debug ribbon in the top-right corner for a cleaner UX.
      debugShowCheckedModeBanner: false,
      // Listen to theme mode changes and apply the corresponding pre-configured themes.
      themeMode: themeProvider.themeMode,
      theme: ThemeConstants.lightTheme,
      darkTheme: ThemeConstants.darkTheme,
      // The app boots into the SplashScreen which checks user session states before loading.
      home: const SplashScreen(),
    );
  }
}
