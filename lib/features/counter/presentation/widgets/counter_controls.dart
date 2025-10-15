
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/counter_cubit.dart';

/// A widget that contains the increment, decrement, and reset buttons.
class CounterControls extends StatelessWidget {
  const CounterControls({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Decrement Button
          FloatingActionButton.small(
            heroTag: 'decrement',
            onPressed: () => context.read<CounterCubit>().decrement(),
            tooltip: 'Decrement',
            child: const Icon(Icons.remove),
          ),

          // Reset Button
          FloatingActionButton.extended(
            heroTag: 'reset',
            onPressed: () => context.read<CounterCubit>().reset(),
            tooltip: 'Reset',
            icon: const Icon(Icons.refresh),
            label: const Text('Reset'),
          ),

          // Increment Button
          FloatingActionButton.small(
            heroTag: 'increment',
            onPressed: () => context.read<CounterCubit>().increment(),
            tooltip: 'Increment',
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
