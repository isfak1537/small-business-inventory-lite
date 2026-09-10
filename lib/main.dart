import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'models/product_model.dart';
import 'providers/inventory_provider.dart';
import 'providers/theme_provider.dart';

import 'screens/dashboard_screen.dart';
import 'screens/inventory_list_screen.dart';
import 'screens/sales_entry_screen.dart';
import 'screens/settings_screen.dart';

void main() async {
  // Ensure that plugin services are initialized before doing async work in main
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive storage mechanism for flutter
  await Hive.initFlutter();

  // Register the generated adapter for our Product model
  if (!Hive.isAdapterRegistered(ProductAdapter().typeId)) {
    Hive.registerAdapter(ProductAdapter());
  }

  // Create an instance of our inventory provider and initialize it (opens the Hive box)
  final inventoryProvider = InventoryProvider();
  await inventoryProvider.init();

  runApp(
    // MultiProvider allows us to inject multiple providers at the top level
    // making them available anywhere down the widget tree.
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: inventoryProvider),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const InventoryApp(),
    ),
  );
}

class InventoryApp extends StatelessWidget {
  const InventoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Listen to theme changes from the ThemeProvider
    final themeProvider = context.watch<ThemeProvider>();

    return MaterialApp(
      title: 'Small Business Inventory',
      debugShowCheckedModeBanner: false,
      themeMode: themeProvider.themeMode,
      // Minimalist Professional Light Theme
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(
          0xFFF8F9FA,
        ), // Clean off-white background
        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white, // White text on dark app bar
          centerTitle: true,
        ),
      ),
      // Sleek Professional Dark Theme
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(elevation: 0, centerTitle: true),
      ),
      home: const MainNavigationScreen(),
    );
  }
}

// A simple bottom navigation wrapper to effortlessly switch between our main screens
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  // The 4 main screens represented by the navigation bar
  final List<Widget> _screens = [
    const DashboardScreen(),
    const InventoryListScreen(),
    const SalesEntryScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.list_alt_outlined),
            selectedIcon: Icon(Icons.list_alt),
            label: 'Inventory',
          ),
          NavigationDestination(
            icon: Icon(Icons.point_of_sale_outlined),
            selectedIcon: Icon(Icons.point_of_sale),
            label: 'Sales',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
