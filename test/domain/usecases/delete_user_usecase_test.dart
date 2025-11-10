import 'package:flutter_test/flutter_test.dart';
import 'package:dart_either/dart_either.dart';
import 'package:prueba_tecnica/core/core.dart';
import 'package:prueba_tecnica/domain/domain.dart';

import '../../mocks/fake_user_repository.dart';

void main() {
  group('DeleteUserUseCase', () {
    late FakeUserRepository repo;

    setUp(() {
      repo = FakeUserRepository();
    });

    test('deletes user on success', () async {
      repo.deleteUserResult = Either<Failure, void>.right(null);

      final usecase = DeleteUserUseCase(repo);
      final res = await usecase.call('1');

      expect(res.isRight, true);
      expect(repo.deleteUserCalls, 1);
    });

    test('returns failure on error', () async {
      repo.deleteUserResult = Either<Failure, void>.left(
        DatabaseFailure('delete failed'),
      );

      final usecase = DeleteUserUseCase(repo);
      final res = await usecase.call('1');

      expect(res.isLeft, true);
      expect(repo.deleteUserCalls, 1);
    });
  });
}
