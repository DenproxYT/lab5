abstract class MainScreenState {}

class MainScreenDataState extends MainScreenState {
  final double mass;
  final double velocity;
  final double energy;

  MainScreenDataState({
    required this.mass,
    required this.velocity,
    required this.energy,
  });
}