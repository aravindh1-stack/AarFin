import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarfin/core/theme/app_theme.dart';
import 'package:aarfin/core/utils/app_state_controller.dart';
import 'package:aarfin/features/auth/views/login_screen.dart';
import 'package:aarfin/features/main_layout.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppStateController(),
      child: const AarFinApp(),
    ),
  );
}

class AarFinApp extends StatelessWidget {
  const AarFinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AarFin - Smart Chit & Finance Management Platform',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: Consumer<AppStateController>(
        builder: (context, state, child) {
          // Switch between Auth Screen and Main App Layout based on login state
          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            switchInCurve: Curves.easeInOut,
            switchOutCurve: Curves.easeInOut,
            child: state.isLoggedIn 
                ? const MainLayout(key: ValueKey('main_layout')) 
                : const LoginScreen(key: ValueKey('login_screen')),
          );
        },
      ),
    );
  }
}
