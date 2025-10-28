import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/main_screen_cubit.dart';
import 'cubit/main_screen_state.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Результаты расчета'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.read<MainScreenCubit>().reset();
            Navigator.pop(context);
          },
        ),
      ),
      body: BlocBuilder<MainScreenCubit, MainScreenState>(
        builder: (context, state) {
          if (state is MainScreenDataState) {
            return _buildResults(state);
          } else {
            return _buildInitial();
          }
        },
      ),
    );
  }

  Widget _buildResults(MainScreenDataState state) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Результаты расчета:',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 30),
          
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  _buildResultRow('Масса тела:', '${state.mass.toStringAsFixed(2)} кг'),
                  _buildResultRow('Скорость:', '${state.velocity.toStringAsFixed(2)} м/с'),
                  const Divider(),
                  _buildResultRow(
                    'Кинетическая энергия:',
                    '${state.energy.toStringAsFixed(2)} Дж',
                    isMain: true,
                  ),
                  _buildResultRow(
                    'В кДж:',
                    '${(state.energy / 1000).toStringAsFixed(2)} кДж',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInitial() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            'Нет данных для отображения',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildResultRow(String label, String value, {bool isMain = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isMain ? 18 : 16,
              fontWeight: isMain ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isMain ? 18 : 16,
              fontWeight: isMain ? FontWeight.bold : FontWeight.normal,
              color: isMain ? Colors.blue : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}