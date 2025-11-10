import 'package:dart_either/dart_either.dart';
import 'package:prueba_tecnica/core/core.dart';
import 'package:prueba_tecnica/domain/domain.dart';

class UpdateUserUseCase {
  final UserRepository repository;

  UpdateUserUseCase(this.repository);

  Future<Either<Failure, void>> call(UserEntity user) async {
    return await repository.updateUser(user);
  }
}
