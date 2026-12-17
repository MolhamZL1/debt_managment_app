import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../core/errors/failures.dart';

/// Executes a repository operation and maps thrown errors into [Failure].
Future<Either<Failure, T>> guardClientRepo<T>(
  Future<T> Function() action,
) async {
  try {
    return Right(await action());
  } on DioException catch (e) {
    return Left(ServerFailure.fromDioError(e));
  } catch (e) {
    return Left(ServerFailure(errMessage: e.toString()));
  }
}
