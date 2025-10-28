import 'package:flutter_bloc/flutter_bloc.dart';
import 'history_state.dart';
import '../../../../data/database_helper.dart';
import '../../../../data/shared_preferences_helper.dart';



class HistoryCubit extends Cubit<HistoryState> {
  final DatabaseHelper _databaseHelper = DatabaseHelper();

  HistoryCubit() : super(HistoryLoading());

  Future<void> loadHistory() async {
    emit(HistoryLoading());
    
    try {
      final calculations = await _databaseHelper.getCalculations();
      final calculationCount = await SharedPreferencesHelper.getCalculationCount();
      final lastCalculation = await SharedPreferencesHelper.getLastCalculation();
      
      emit(HistoryLoaded(
        calculations: calculations,
        calculationCount: calculationCount,
        lastCalculation: lastCalculation,
      ));
    } catch (e) {
      emit(HistoryError('Ошибка загрузки истории: $e'));
    }
  }

  Future<void> deleteCalculation(int id) async {
    try {
      await _databaseHelper.deleteCalculation(id);
      loadHistory(); // Перезагружаем данные
    } catch (e) {
      emit(HistoryError('Ошибка удаления: $e'));
    }
  }
}