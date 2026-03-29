class SimulatorMockData {
  static const List<String> qubits = ['q0', 'q1', 'q2'];

  static const Map<String, double> probabilities = {
    '|00⟩': 1.0,
    '|01⟩': 0.0,
    '|10⟩': 0.0,
    '|11⟩': 0.0,
  };

  static const Map<String, String> statusInfo = {
    'Current Step': '0',
    'Current State': '|00⟩',
    'Last Action': 'Ready',
  };
}
