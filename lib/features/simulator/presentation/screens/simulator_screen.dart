import 'package:flutter/material.dart';
import '../../../../shared/constants/app_spacing.dart';
import '../widgets/circuit_panel.dart';
import '../widgets/controls_panel.dart';
import '../widgets/output_panel.dart';

class SimulatorScreen extends StatelessWidget {
  const SimulatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quantum Circuit Simulator'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () {},
          ),
        ],
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
        child: Column(
          children: [
            CircuitPanel(),
            ControlsPanel(),
            OutputPanel(),
            SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
    );
  }
}
