// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';
import 'package:frontend/core/util/result/failure.dart';
import 'package:frontend/core/util/result/success.dart';
import 'package:frontend/features/auth/data/datasources/remote_data_source.dart';

import '../../domain/repositories/auth_repo.dart';

class AuthRepositoryImp implements AuthRepository {
  final AuthRemoteDataSource dataSource;

  AuthRepositoryImp({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, Success>> signIn(String email, String password) async {
    try {
      await dataSource.signIn(password, email);
      return Right(Success());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Success>> signUp(
      String username, String email, String password) async {
    try {
      await dataSource.signUp(email, password, username);
      return Right(Success());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    try {
      return await dataSource.isLoggedIn();
    } catch (_) {
      return false;
    }
  }
}
