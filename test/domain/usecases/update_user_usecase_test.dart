import 'package:flutter_test/flutter_test.dart';
import 'package:dart_either/dart_either.dart';
import 'package:prueba_tecnica/core/core.dart';
import 'package:prueba_tecnica/domain/domain.dart';

import '../../mocks/fake_user_repository.dart';

void main() {
  group('UpdateUserUseCase', () {
    late FakeUserRepository repo;

    setUp(() {
      repo = FakeUserRepository();
    });

    test('updates user on success', () async {
      final user = UserEntity(
        id: '1',
        nombre: 'Carla',
        apellido: 'Lopez',
        fechaNacimiento: DateTime(1992),
      );
      repo.updateUserResult = Either<Failure, void>.right(null);

      final usecase = UpdateUserUseCase(repo);
      final res = await usecase.call(user);

      expect(res.isRight, true);
      expect(repo.updateUserCalls, 1);
    });

    test('returns failure on error', () async {
      final user = UserEntity(
        id: '2',
        nombre: 'Pablo',
        apellido: 'Suarez',
        fechaNacimiento: DateTime(1988),
      );
      repo.updateUserResult = Either<Failure, void>.left(
        DatabaseFailure('update failed'),
      );

      final usecase = UpdateUserUseCase(repo);
      final res = await usecase.call(user);

      expect(res.isLeft, true);
      expect(repo.updateUserCalls, 1);
    });
  });
}
