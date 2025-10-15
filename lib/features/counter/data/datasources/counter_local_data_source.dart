import 'dart:async';

import '../models/counter_model.dart';

abstract class CounterLocalDataSource {
  Future<CounterModel> getCounter();
  Future<CounterModel> incrementCounter();
}

class CounterLocalDataSourceImpl implements CounterLocalDataSource {
  int _counter = 0; // Simulate a local database or cache

  @override
  Future<CounterModel> getCounter() async {
    return Future.value(CounterModel(value: _counter));
  }

  @override
  Future<CounterModel> incrementCounter() async {
    _counter++;
    return Future.value(CounterModel(value: _counter));
  }
}
