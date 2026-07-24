import 'package:sqflite/sqflite.dart' as sql;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../config/database_config.dart';
import '../models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<UserModel?> getUser();
  Future<void> saveUser(UserModel user);
  Future<void> saveSecureToken(String key, String token);
  Future<String?> getSecureToken(String key);
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final sql.Database database;
  final FlutterSecureStorage secureStorage;

  AuthLocalDataSourceImpl({
    required this.database,
    required this.secureStorage,
  });

  @override
  Future<UserModel?> getUser() async {
    try {
      final results = await database.query(
        DatabaseConfig.usersTable,
        limit: 1, // We only expect one active user per device for now
      );

      if (results.isEmpty) return null;
      return UserModel.fromJson(results.first);
    } catch (e) {
      throw DatabaseException('Failed to fetch user', e.toString());
    }
  }

  @override
  Future<void> saveUser(UserModel user) async {
    try {
      await database.insert(
        DatabaseConfig.usersTable,
        user.toJson(),
        conflictAlgorithm: sql.ConflictAlgorithm.replace,
      );
    } catch (e) {
      throw DatabaseException('Failed to save user', e.toString());
    }
  }

  @override
  Future<void> saveSecureToken(String key, String token) async {
    try {
      await secureStorage.write(key: key, value: token);
    } catch (e) {
      throw SecurityException('Failed to save secure token', e.toString());
    }
  }

  @override
  Future<String?> getSecureToken(String key) async {
    try {
      return await secureStorage.read(key: key);
    } catch (e) {
      throw SecurityException('Failed to read secure token', e.toString());
    }
  }
}
