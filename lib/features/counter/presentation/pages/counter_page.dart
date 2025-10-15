
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/counter_cubit.dart';
import '../cubit/counter_state.dart';
import '../widgets/counter_controls.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Clean Cubit Counter'),
        // The reset button has been moved to the CounterControls widget.
      ),
      body: BlocBuilder<CounterCubit, CounterState>(
        builder: (context, state) {
          // Determine the correct label based on the counter value.
          final String clicksLabel = (state.value == 1) ? 'click...' : 'clicks...';

          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                // Display the counter value.
                Text(
                  '${state.value}',
                  style: Theme.of(context).textTheme.displayLarge,
                ),
                // Display the singular/plural label.
                Text(
                  clicksLabel,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          );
        },
      ),
      // Use BottomAppBar to place the controls at the bottom of the screen.
      bottomNavigationBar: const BottomAppBar(
        color: Colors.transparent,
        elevation: 0,
        child: CounterControls(),
      ),
    );
  }
}
