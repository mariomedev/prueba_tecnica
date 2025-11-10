import 'package:flutter_test/flutter_test.dart';
import 'package:dart_either/dart_either.dart';
import 'package:prueba_tecnica/core/core.dart';
import 'package:prueba_tecnica/domain/domain.dart';

import '../../mocks/fake_user_repository.dart';

void main() {
  group('GetAllUsersUseCase', () {
    late FakeUserRepository repo;

    setUp(() {
      repo = FakeUserRepository();
    });

    test('returns users on success', () async {
      final user = UserEntity(
        id: '1',
        nombre: 'Juan',
        apellido: 'Perez',
        fechaNacimiento: DateTime(1990),
      );
      repo.getAllUsersResult = Either<Failure, List<UserEntity>>.right([user]);

      final usecase = GetAllUsersUseCase(repo);
      final res = await usecase.call();

      expect(res.isRight, true);
      expect(repo.getAllUsersCalls, 1);
    });

    test('returns failure on error', () async {
      final failure = DatabaseFailure('db error');
      repo.getAllUsersResult = Either<Failure, List<UserEntity>>.left(failure);

      final usecase = GetAllUsersUseCase(repo);
      final res = await usecase.call();

      expect(res.isLeft, true);
      expect(repo.getAllUsersCalls, 1);
    });
  });
}
