import '../../../data/models/calculation_model.dart';

abstract class HistoryState {}

class HistoryLoading extends HistoryState {}

class HistoryLoaded extends HistoryState {
  final List<Calculation> calculations;
  final int calculationCount;
  final String lastCalculation;

  HistoryLoaded({
    required this.calculations,
    required this.calculationCount,
    required this.lastCalculation,
  });
}

class HistoryError extends HistoryState {
  final String message;

  HistoryError(this.message);
}