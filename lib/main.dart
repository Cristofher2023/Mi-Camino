import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'providers/app_state.dart';
import 'screens/login_screen.dart';
import 'screens/main_layout.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final appState = AppState();
  runApp(
    AppStateProvider(
      state: appState,
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppStateProvider.of(context);

    return MaterialApp(
      title: 'Mi Camino',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: ListenableBuilder(
        listenable: appState,
        builder: (context, child) {
          return appState.isLoggedIn 
              ? const MainLayout() 
              : const LoginScreen();
        },
      ),
    );
  }
}
