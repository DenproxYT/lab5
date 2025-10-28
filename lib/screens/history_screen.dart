import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/history_cubit.dart';
import 'cubit/history_state.dart';
import '../../data/models/calculation_model.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HistoryCubit()..loadHistory(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('История расчетов'),
          centerTitle: true,
        ),
        body: BlocBuilder<HistoryCubit, HistoryState>(
          builder: (context, state) {
            if (state is HistoryLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is HistoryError) {
              return Center(child: Text(state.message));
            } else if (state is HistoryLoaded) {
              return _buildHistoryList(state, context);
            }
            return Container();
          },
        ),
      ),
    );
  }

  Widget _buildHistoryList(HistoryLoaded state, BuildContext context) {
    return Column(
      children: [
        // Статистика из SharedPreferences
        Card(
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  'Общее количество расчетов: ${state.calculationCount}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text('Последний расчет: ${state.lastCalculation}'),
              ],
            ),
          ),
        ),
        
        // Список расчетов из SQflite
        Expanded(
          child: ListView.builder(
            itemCount: state.calculations.length,
            itemBuilder: (context, index) {
              final calculation = state.calculations[index];
              return _buildCalculationItem(calculation, context);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCalculationItem(Calculation calculation, BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ListTile(
        leading: const Icon(Icons.calculate, color: Colors.blue),
        title: Text('${calculation.energy.toStringAsFixed(2)} Дж'),
        subtitle: Text(
          'Масса: ${calculation.mass.toStringAsFixed(2)} кг, '
          'Скорость: ${calculation.velocity.toStringAsFixed(2)} м/с\n'
          '${calculation.timestamp.toString()}'
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () {
            if (calculation.id != null) {
              context.read<HistoryCubit>().deleteCalculation(calculation.id!);
            }
          },
        ),
      ),
    );
  }
}