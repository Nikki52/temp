import '../database/database_helper.dart';
import '../models/water_entry.dart';

class WaterRepository {
  final dbHelper = DatabaseHelper.instance;

  // Insert a new water entry (e.g. add 0.25 L)
  Future<int> insertWaterEntry(WaterEntry entry) async {
    final db = await dbHelper.database;
    return await db.insert('water_entries', entry.toMap());
  }

  // Get all water entries for a specific date
  Future<List<WaterEntry>> getEntriesForDate(String date) async {
    final db = await dbHelper.database;
    final result = await db.query(
      'water_entries',
      where: 'date = ?',
      whereArgs: [date],
    );
    return result.map((map) => WaterEntry.fromMap(map)).toList();
  }

  // Get total water consumed for a date (used by Water Card)
  Future<double> getTotalForDate(String date) async {
    final entries = await getEntriesForDate(date);
    double total = 0.0;
    for (final entry in entries) {
      total += entry.amount;
    }
    return total;
  }

  // Delete a water entry
  Future<void> deleteWaterEntry(int id) async {
    final db = await dbHelper.database;
    await db.delete('water_entries', where: 'id = ?', whereArgs: [id]);
  }
}