import 'package:flutter_bloc/flutter_bloc.dart';
import 'main_screen_state.dart';
import '../../../data/database_helper.dart';
import '../../../data/shared_preferences_helper.dart';
import '../../../data/models/calculation_model.dart';

class MainScreenCubit extends Cubit<MainScreenState> {
  final DatabaseHelper _databaseHelper = DatabaseHelper();

  MainScreenCubit() : super(MainScreenDataState(
    mass: 0,
    velocity: 0,
    energy: 0,
  ));

  Future<void> calculateEnergy(double mass, double velocity) async {
    if (mass <= 0 || velocity < 0) {
      emit(MainScreenDataState(
        mass: 0,
        velocity: 0,
        energy: 0,
      ));
      return;
    }

    double energy = 0.5 * mass * velocity * velocity;
    
    // Сохраняем в базу данных
    final calculation = Calculation(
      mass: mass,
      velocity: velocity,
      energy: energy,
      timestamp: DateTime.now(),
    );
    
    await _databaseHelper.insertCalculation(calculation);
    
    // Сохраняем в SharedPreferences
    await SharedPreferencesHelper.incrementCalculationCount();
    await SharedPreferencesHelper.saveLastCalculation(
      'Масса: ${mass.toStringAsFixed(2)} кг, Скорость: ${velocity.toStringAsFixed(2)} м/с, Энергия: ${energy.toStringAsFixed(2)} Дж'
    );

    emit(MainScreenDataState(
      mass: mass,
      velocity: velocity,
      energy: energy,
    ));
  }

  void reset() {
    emit(MainScreenDataState(
      mass: 0,
      velocity: 0,
      energy: 0,
    ));
  }
}