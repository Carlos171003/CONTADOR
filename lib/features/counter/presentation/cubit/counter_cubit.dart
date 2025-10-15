
import 'package:flutter_bloc/flutter_bloc.dart';
import 'counter_state.dart';

/// A [Cubit] that manages the counter state.
class CounterCubit extends Cubit<CounterState> {
  /// The initial state of the counter is 0.
  CounterCubit() : super(const CounterState(value: 0));

  /// Increments the counter value by 1.
  void increment() {
    emit(CounterState(value: state.value + 1));
  }

  /// Decrements the counter value by 1, if the value is greater than 0.
  void decrement() {
    if (state.value > 0) {
      emit(CounterState(value: state.value - 1));
    }
  }

  /// Resets the counter value to 0.
  void reset() {
    emit(const CounterState(value: 0));
  }
}
