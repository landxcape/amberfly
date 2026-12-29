import 'package:fpdart/fpdart.dart';
import 'package:amberfly/core/error/app_error.dart';

typedef Result<T> = Either<AppError, T>;
typedef VoidResult = Either<AppError, Unit>;
