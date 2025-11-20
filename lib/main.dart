import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wear_plus/wear_plus.dart';
import 'package:wear_os/providers/health_provider.dart';
import 'package:wear_os/screens/main_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HealthProvider()..init()),
      ],
      child: AmbientMode(
        builder: (context, mode, child) {
          return MaterialApp(
            title: 'WearFit Pro',
            theme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.light,
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF2D5F3F),
                brightness: Brightness.light,
                primary: const Color(0xFF2D5F3F),
                secondary: const Color(0xFFFF6B35),
              ),
              scaffoldBackgroundColor: const Color(0xFFF5F5F5),
              visualDensity: VisualDensity.compact,
              appBarTheme: const AppBarTheme(
                backgroundColor: Color(0xFF2D5F3F),
                foregroundColor: Colors.white,
                elevation: 0,
              ),
            ),
            home: const MainScreen(),
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}
