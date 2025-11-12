import 'package:sqflite/sqflite.dart';
import '../../core/db_helper.dart';
import '../../models/user_model.dart';

class UserService {
  static Future<int> insertUser(User user) async {
    final db = await DBHelper.database;
    return await db.insert('users', user.toMap());
  }

  static Future<List<User>> getAllUsers() async {
    final db = await DBHelper.database;
    final List<Map<String, dynamic>> maps = await db.query('users');
    return List.generate(maps.length, (i) => User.fromMap(maps[i]));
  }

  static Future<int> updateUser(User user) async {
    final db = await DBHelper.database;
    return await db.update(
      'users',
      user.toMap(),
      where: 'id = ?',
      whereArgs: [user.id],
    );
  }

  static Future<int> deleteUser(int id) async {
    final db = await DBHelper.database;
    return await db.delete('users', where: 'id = ?', whereArgs: [id]);
  }
}
