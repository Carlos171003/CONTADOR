import 'package:get_it/get_it.dart';

import '../../features/counter/presentation/cubit/counter_cubit.dart';

final sl = GetIt.instance;

void init() {
  // --- Counter Feature ---
  // Register Cubit
  sl.registerFactory(() => CounterCubit());

  // We remove the previous Bloc, UseCases and Repository registrations 
  // as the Cubit is self-contained for this simple example.
}