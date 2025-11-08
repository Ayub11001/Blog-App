import 'package:blogger_app/core/error/exceptions.dart';
import 'package:blogger_app/core/error/failure.dart';
import 'package:blogger_app/core/network/connection_checker.dart';
import 'package:blogger_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:blogger_app/core/common/entities/user.dart';
import 'package:blogger_app/features/auth/data/models/user_model.dart';
import 'package:blogger_app/features/auth/domain/repository/auth_repo.dart';
import 'package:fpdart/fpdart.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final ConnectionChecker connectionChecker;
  const AuthRepositoryImpl(this.remoteDataSource, this.connectionChecker);

  @override
  Future<Either<Failure, User>> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    return _getUser(
      () async => await remoteDataSource.loginWithEmailPassword(
        email: email,
        password: password,
      ),
    );
  }

  @override
  Future<Either<Failure, User>> signUpWithEmailAndPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    return _getUser(
      () async => await remoteDataSource.signUpWithEmailPassword(
        name: name,
        email: email,
        password: password,
      ),
    );
  }

  Future<Either<Failure, User>> _getUser(Future<User> Function() fun) async {
    try {
      if (!await connectionChecker.isConnected) {
        return left(Failure('No internet Connection'));
      }

      final user = await fun();

      return right(user);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, User>> currentUser() async {
    try {
      if (!await (connectionChecker.isConnected)) {
        final session = remoteDataSource.currentUserSession;

        if (session == null) {
          return left(Failure('User not found!'));
        }

        return right(
          UserModel(
            email: session.user.email ?? '',
            name: '',
            id: session.user.id,
          ),
        );
      }
      final user = await remoteDataSource.getCurrentUserData();

      if (user == null) {
        return left(Failure('User not logged in1'));
      }

      return right(user);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }
}
