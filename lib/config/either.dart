// either.dart
abstract class Either<L, R> {
  T fold<T>(T Function(L l) leftOp, T Function(R r) rightOp);
}

class Left<L, R> extends Either<L, R> {
  final L _value;
  Left(this._value);

  @override
  T fold<T>(T Function(L l) leftOp, T Function(R r) rightOp) => leftOp(_value);
}

class Right<L, R> extends Either<L, R> {
  final R _value;
  Right(this._value);

  @override
  T fold<T>(T Function(L l) leftOp, T Function(R r) rightOp) => rightOp(_value);
}
