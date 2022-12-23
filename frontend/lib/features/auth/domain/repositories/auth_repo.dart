import 'package:dartz/dartz.dart';
import 'package:frontend/core/util/result/failure.dart';
import 'package:frontend/core/util/result/success.dart';

abstract class AuthRepository {
  Future<Either<Failure, Success>> signUp(
    String username,
    String email,
    String password,
  );

  Future<Either<Failure, Success>> signIn(
    String email,
    String password,
  );

  Future<bool> isLoggedIn();
}
