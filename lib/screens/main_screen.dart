import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/main_screen_cubit.dart';
import 'result_screen.dart';
import 'history_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final _massController = TextEditingController();
  final _velocityController = TextEditingController();

  @override
  void dispose() {
    _massController.dispose();
    _velocityController.dispose();
    super.dispose();
  }

  void _calculate(BuildContext context) {
    if (_massController.text.isEmpty || _velocityController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Заполните все поля')),
      );
      return;
    }

    double mass = double.parse(_massController.text);
    double velocity = double.parse(_velocityController.text);
    
    // Передаем данные в Cubit
    context.read<MainScreenCubit>().calculateEnergy(mass, velocity);
    
    // Переходим на экран результатов
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ResultScreen()),
    );
  }

  void _openHistory(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const HistoryScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Калькулятор кинетической энергии'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.history),
          onPressed: () => _openHistory(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Введите параметры тела:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            
            TextField(
              controller: _massController,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Масса (кг)',
                border: OutlineInputBorder(),
                hintText: 'Например: 10.0',
              ),
            ),
            const SizedBox(height: 16),
            
            TextField(
              controller: _velocityController,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Скорость (м/с)',
                border: OutlineInputBorder(),
                hintText: 'Например: 5.0',
              ),
            ),
            const SizedBox(height: 30),
            
            ElevatedButton(
              onPressed: () => _calculate(context),
              child: const Text('Рассчитать энергию'),
            ),
          ],
        ),
      ),
    );
  }
}