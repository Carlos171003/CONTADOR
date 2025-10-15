
import 'package:equatable/equatable.dart';

/// The state for the CounterCubit.
/// It holds the current counter value.
class CounterState extends Equatable {
  final int value;

  const CounterState({required this.value});

  @override
  List<Object> get props => [value];
}
