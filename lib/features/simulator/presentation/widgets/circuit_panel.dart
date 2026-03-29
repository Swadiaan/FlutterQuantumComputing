import 'package:flutter/material.dart';
import '../../../../shared/widgets/app_section_card.dart';
import '../../data/simulator_mock_data.dart';
import 'gate_chip.dart';
import 'qubit_wire_row.dart';

class CircuitPanel extends StatelessWidget {
  const CircuitPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return AppSectionCard(
      title: 'Circuit Area',
      child: Column(
        children: [
          QubitWireRow(
            label: SimulatorMockData.qubits[0],
            gates: const [
              GateChip(label: 'H'),
              SizedBox(width: 80),
              GateChip(label: 'X', color: Colors.orangeAccent),
            ],
          ),
          QubitWireRow(
            label: SimulatorMockData.qubits[1],
            gates: const [
              SizedBox(width: 40),
              GateChip(label: 'H'),
            ],
          ),
          QubitWireRow(
            label: SimulatorMockData.qubits[2],
            gates: const [
              GateChip(label: 'X', color: Colors.orangeAccent),
            ],
          ),
        ],
      ),
    );
  }
}
