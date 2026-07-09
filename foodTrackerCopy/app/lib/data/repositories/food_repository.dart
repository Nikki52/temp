import '../database/database_helper.dart';
import '../models/food_entry.dart';

class FoodRepository {
  final dbHelper = DatabaseHelper.instance;

  // Insert a new food entry
  Future<int> insertFoodEntry(FoodEntry entry) async {
    final db = await dbHelper.database;
    return await db.insert('food_entries', entry.toMap());
  }

  // Get all food entries for a specific date
  Future<List<FoodEntry>> getEntriesForDate(String date) async {
    final db = await dbHelper.database;
    final result = await db.query(
      'food_entries',
      where: 'date = ?',
      whereArgs: [date],
    );
    return result.map((map) => FoodEntry.fromMap(map)).toList();
  }

  // Get entries for a specific meal type on a specific date
  Future<List<FoodEntry>> getEntriesForMeal(String date, String mealType) async {
    final db = await dbHelper.database;
    final result = await db.query(
      'food_entries',
      where: 'date = ? AND mealType = ?',
      whereArgs: [date, mealType],
    );
    return result.map((map) => FoodEntry.fromMap(map)).toList();
  }

  // Get total calories/macros for a date (used by Calories & Macro cards)
  Future<Map<String, int>> getTotalsForDate(String date) async {
    final entries = await getEntriesForDate(date);

    int calories = 0;
    int protein = 0;
    int carbs = 0;
    int fat = 0;
    int fiber = 0;

    for (final entry in entries) {
      calories += entry.calories;
      protein += entry.protein;
      carbs += entry.carbs;
      fat += entry.fat;
      fiber += entry.fiber;
    }

    return {
      'calories': calories,
      'protein': protein,
      'carbs': carbs,
      'fat': fat,
      'fiber': fiber,
    };
  }

  // Delete a food entry
  Future<void> deleteFoodEntry(int id) async {
    final db = await dbHelper.database;
    await db.delete('food_entries', where: 'id = ?', whereArgs: [id]);
  }
}