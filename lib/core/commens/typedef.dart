import 'package:fpdart/fpdart.dart';

typedef FutureEither<T> = Future<Either<dynamic, T>>;
typedef FutureVoid = FutureEither<void>;
