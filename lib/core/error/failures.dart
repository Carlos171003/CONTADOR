
import 'package:equatable/equatable.dart';

// General failures
abstract class Failure extends Equatable {
  const Failure([List properties = const <dynamic>[]]);

  @override
  List<Object> get props => [];
}

// Specific failures
class ServerFailure extends Failure {}

class CacheFailure extends Failure {}
