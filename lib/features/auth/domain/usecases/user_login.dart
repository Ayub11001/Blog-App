import 'package:blogger_app/core/error/failure.dart';
import 'package:blogger_app/core/usecase/usecase.dart';
import 'package:blogger_app/core/common/entities/user.dart';
import 'package:blogger_app/features/auth/domain/repository/auth_repo.dart';
import 'package:fpdart/fpdart.dart';

class UserLogin implements UseCase<User, UserLoginParams> {
  final AuthRepository authRepository;
  const UserLogin(this.authRepository);
  @override
  Future<Either<Failure, User>> call(UserLoginParams params) async {
    return await authRepository.loginWithEmailAndPassword(
      email: params.email,
      password: params.password,
    );
  }
}

class UserLoginParams {
  final String password;
  final String email;

  UserLoginParams({required this.password, required this.email});
}
