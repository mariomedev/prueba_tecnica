import 'package:flutter_test/flutter_test.dart';
import 'package:dart_either/dart_either.dart';
import 'package:prueba_tecnica/core/core.dart';
import 'package:prueba_tecnica/domain/domain.dart';

import '../../mocks/fake_user_repository.dart';

void main() {
  group('CreateUserUseCase', () {
    late FakeUserRepository repo;

    setUp(() {
      repo = FakeUserRepository();
    });

    test('creates user on success', () async {
      final user = UserEntity(
        id: '1',
        nombre: 'Ana',
        apellido: 'Gomez',
        fechaNacimiento: DateTime(1995),
      );
      repo.createUserResult = Either<Failure, void>.right(null);

      final usecase = CreateUserUseCase(repo);
      final res = await usecase.call(user);

      expect(res.isRight, true);
      expect(repo.createUserCalls, 1);
    });

    test('returns failure on error', () async {
      final user = UserEntity(
        id: '2',
        nombre: 'Luis',
        apellido: 'Diaz',
        fechaNacimiento: DateTime(1985),
      );
      final failure = DatabaseFailure('unable to create');
      repo.createUserResult = Either<Failure, void>.left(failure);

      final usecase = CreateUserUseCase(repo);
      final res = await usecase.call(user);

      expect(res.isLeft, true);
      expect(repo.createUserCalls, 1);
    });
  });
}
