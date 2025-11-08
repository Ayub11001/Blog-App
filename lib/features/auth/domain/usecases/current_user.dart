import 'package:blogger_app/core/error/failure.dart';
import 'package:blogger_app/core/usecase/usecase.dart';
import 'package:blogger_app/core/common/entities/user.dart';
import 'package:blogger_app/features/auth/domain/repository/auth_repo.dart';
import 'package:fpdart/fpdart.dart';

class CurrentUser implements UseCase<User, NoParams> {
  final AuthRepository authRepository;

  CurrentUser({required this.authRepository});
  @override
  Future<Either<Failure, User>> call(NoParams params) async {
    return authRepository.currentUser();
  }
}
