import 'package:flutter/material.dart';
import 'screens/dashboard_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SaintThomasFinanceApp());
}

class SaintThomasFinanceApp extends StatelessWidget {
  const SaintThomasFinanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Saint Thomas School Finance Manager',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF174A35)),
        useMaterial3: true,
      ),
      home: const DashboardScreen(),
    );
  }
}
