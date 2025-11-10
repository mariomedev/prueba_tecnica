import 'package:flutter_test/flutter_test.dart';
import 'package:dart_either/dart_either.dart';
import 'package:prueba_tecnica/core/core.dart';
import 'package:prueba_tecnica/domain/domain.dart';

import '../../mocks/fake_user_repository.dart';

void main() {
  group('GetUserByIdUseCase', () {
    late FakeUserRepository repo;

    setUp(() {
      repo = FakeUserRepository();
    });

    test('returns user on success', () async {
      final user = UserEntity(
        id: '1',
        nombre: 'María',
        apellido: 'Lopez',
        fechaNacimiento: DateTime(1993),
      );
      repo.getUserByIdResult = Either<Failure, UserEntity>.right(user);

      final usecase = GetUserByIdUseCase(repo);
      final res = await usecase.call('1');

      expect(res.isRight, true);
      expect(repo.getUserByIdCalls, 1);
    });

    test('returns failure on error', () async {
      repo.getUserByIdResult = Either<Failure, UserEntity>.left(
        DatabaseFailure('not found'),
      );

      final usecase = GetUserByIdUseCase(repo);
      final res = await usecase.call('1');

      expect(res.isLeft, true);
      expect(repo.getUserByIdCalls, 1);
    });
  });
}
