import 'dart:convert';
import 'package:sqflite/sqflite.dart';
import '../db_helper.dart';
import '../../api_service.dart';

class AppRepository {
  final ApiService api;
  AppRepository(this.api);

  Future<List<Map<String, dynamic>>> getFacts() async {
    try {
      final facts = await api.fetchFacts();

      final db = await DBHelper.db;
      final batch = db.batch();
      for (final f in facts) {
        batch.insert('facts', f, conflictAlgorithm: ConflictAlgorithm.replace);
      }
      await batch.commit(noResult: true);

      return facts;
    } catch (_) {
      final db = await DBHelper.db;
      return db.query('facts');
    }
  }

  Future<Map<String, dynamic>> submitAndSave({
    required Map<String, bool> answers,
    required String name,
    required String email,
  }) async {
    final result = await api.recommend(answers: answers, name: name, email: email);

    final db = await DBHelper.db;
    await db.insert('history', {
      'created_at': DateTime.now().toIso8601String(),
      'result_json': jsonEncode(result),
    });

    return result;
  }

  Future<List<Map<String, dynamic>>> getHistory() async {
    final db = await DBHelper.db;
    return db.query('history', orderBy: 'id DESC');
  }
}
