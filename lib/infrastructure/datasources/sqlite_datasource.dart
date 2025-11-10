import 'package:dart_either/dart_either.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import 'package:prueba_tecnica/core/failures/failures.dart';
import 'package:prueba_tecnica/infrastructure/infrastructure.dart';
import 'package:prueba_tecnica/domain/domain.dart';

class SqliteDatasource implements UserDatasource {
  static const _databaseName = 'users.db';
  static const _databaseVersion = 1;

  Database? _database;

  Future<Database> get _db async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final path = join(await getDatabasesPath(), _databaseName);
    final db = await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
      onOpen: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
    );
    return db;
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id TEXT PRIMARY KEY,
        nombre TEXT NOT NULL,
        apellido TEXT NOT NULL,
        fechaNacimiento TEXT NOT NULL
      );
    ''');

    await db.execute('''
      CREATE TABLE addresses (
        id TEXT PRIMARY KEY,
        userId TEXT NOT NULL,
        calle TEXT NOT NULL,
        ciudad TEXT NOT NULL,
        departamento TEXT,
        municipio TEXT,
        pais TEXT NOT NULL,
        codigoPostal TEXT NOT NULL,
        FOREIGN KEY (userId) REFERENCES users (id) ON DELETE CASCADE
      );
    ''');
  }

  Future<void> close() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
    }
  }

  @override
  Future<Either<Failure, dynamic>> insertUser(UserEntity user) async {
    try {
      final db = await _db;
      await db.insert('users', UserMapper.toDatabase(user));

      for (final dir in user.direcciones) {
        await db.insert('addresses', AddressMapper.toDatabase(dir, user.id));
      }
      return Either.right(null);
    } catch (e) {
      return Either.left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, dynamic>> getAllUsers() async {
    try {
      final db = await _db;
      final List<Map<String, dynamic>> userMaps = await db.query('users');

      final result = await Future.wait(
        userMaps.map((userMap) async {
          final List<Map<String, dynamic>> addressMaps = await db.query(
            'addresses',
            where: 'userId = ?',
            whereArgs: [userMap['id']],
          );

          return {...userMap, 'direcciones': addressMaps};
        }),
      );

      return Either.right(result);
    } catch (e) {
      return Either.left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, dynamic>> getUserById(String id) async {
    try {
      final db = await _db;
      final userMaps = await db.query(
        'users',
        where: 'id = ?',
        whereArgs: [id],
        limit: 1,
      );
      if (userMaps.isEmpty) {
        return Either.left(NotFoundFailure('User not found: $id'));
      }

      final addressMaps = await db.query(
        'addresses',
        where: 'userId = ?',
        whereArgs: [id],
      );
      final merged = {...userMaps.first, 'direcciones': addressMaps};
      return Either.right(merged);
    } catch (e) {
      return Either.left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, dynamic>> updateUser(UserEntity user) async {
    try {
      final db = await _db;
      final count = await db.update(
        'users',
        UserMapper.toDatabase(user),
        where: 'id = ?',
        whereArgs: [user.id],
      );

      if (count == 0) {
        return Either.left(NotFoundFailure('User not found: ${user.id}'));
      }

      await db.delete('addresses', where: 'userId = ?', whereArgs: [user.id]);
      for (final dir in user.direcciones) {
        await db.insert('addresses', AddressMapper.toDatabase(dir, user.id));
      }
      return Either.right(null);
    } catch (e) {
      return Either.left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, dynamic>> deleteUserById(String id) async {
    try {
      final db = await _db;
      final count = await db.delete('users', where: 'id = ?', whereArgs: [id]);

      if (count == 0) {
        return Either.left(NotFoundFailure('User not found: $id'));
      }

      return Either.right(null);
    } catch (e) {
      return Either.left(DatabaseFailure(e.toString()));
    }
  }
}
