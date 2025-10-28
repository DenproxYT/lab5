import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesHelper {
  static const String _calculationCountKey = 'calculation_count';
  static const String _lastCalculationKey = 'last_calculation';

  static Future<void> incrementCalculationCount() async {
    final prefs = await SharedPreferences.getInstance();
    int count = prefs.getInt(_calculationCountKey) ?? 0;
    await prefs.setInt(_calculationCountKey, count + 1);
  }

  static Future<int> getCalculationCount() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_calculationCountKey) ?? 0;
  }

  static Future<void> saveLastCalculation(String calculation) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_lastCalculationKey, calculation);
  }

  static Future<String> getLastCalculation() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_lastCalculationKey) ?? 'Нет расчетов';
  }
}