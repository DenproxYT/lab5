class Calculation {
  final int? id;
  final double mass;
  final double velocity;
  final double energy;
  final DateTime timestamp;

  Calculation({
    this.id,
    required this.mass,
    required this.velocity,
    required this.energy,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'mass': mass,
      'velocity': velocity,
      'energy': energy,
      'timestamp': timestamp.millisecondsSinceEpoch,
    };
  }

  factory Calculation.fromMap(Map<String, dynamic> map) {
    return Calculation(
      id: map['id'],
      mass: map['mass'],
      velocity: map['velocity'],
      energy: map['energy'],
      timestamp: DateTime.fromMillisecondsSinceEpoch(map['timestamp']),
    );
  }
}