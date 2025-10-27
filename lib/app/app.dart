import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'theme.dart';
import '../features/auth/auth_service.dart';
import '../features/auth/login_screen.dart';
import '../features/home/home_screen.dart';
import '../features/library/watchlist_screen.dart';
import '../features/library/watched_screen.dart';
import '../features/search/search_screen.dart';
import '../features/library/library_service.dart';

class MyFlixApp extends StatelessWidget {
  const MyFlixApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthService()),
        Provider(create: (_) => LibraryService()),
      ],
      child: MaterialApp(
        title: 'CineList',
        theme: AppTheme.darkTheme,
        home: const AuthWrapper(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);
    
    if (authService.user == null) {
      return const LoginScreen();
    }
    
    return const MainApp();
  }
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const WatchlistScreen(),
    const WatchedScreen(),
    const SearchScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: [
          BottomNavigationBarItem(
            icon: PhosphorIcon(PhosphorIcons.house(PhosphorIconsStyle.regular)),
            activeIcon: PhosphorIcon(PhosphorIcons.house(PhosphorIconsStyle.fill)),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: PhosphorIcon(PhosphorIcons.bookmarkSimple(PhosphorIconsStyle.regular)),
            activeIcon: PhosphorIcon(PhosphorIcons.bookmarkSimple(PhosphorIconsStyle.fill)),
            label: 'Watchlist',
          ),
          BottomNavigationBarItem(
            icon: PhosphorIcon(PhosphorIcons.checkCircle(PhosphorIconsStyle.regular)),
            activeIcon: PhosphorIcon(PhosphorIcons.checkCircle(PhosphorIconsStyle.fill)),
            label: 'Watched',
          ),
          BottomNavigationBarItem(
            icon: PhosphorIcon(PhosphorIcons.magnifyingGlass(PhosphorIconsStyle.regular)),
            activeIcon: PhosphorIcon(PhosphorIcons.magnifyingGlass(PhosphorIconsStyle.bold)),
            label: 'Search',
          ),
        ],
      ),
    );
  }
}