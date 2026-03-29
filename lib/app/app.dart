import 'package:flutter/material.dart';
import '../features/simulator/presentation/screens/simulator_screen.dart';
import 'theme/app_theme.dart';

class QuantumSimulatorApp extends StatelessWidget {
  const QuantumSimulatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quantum Simulator',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const SimulatorScreen(),
    );
  }
}
