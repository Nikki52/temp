class FoodEntry {
  final int? id;
  final String mealType;
  final String foodName;
  final int calories;
  final int protein;
  final int carbs;
  final int fat;
  final int fiber;
  final String date;

  FoodEntry({
    this.id,
    required this.mealType,
    required this.foodName,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.fiber,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'mealType': mealType,
      'foodName': foodName,
      'calories': calories,
      'protein': protein,
      'carbs': carbs,
      'fat': fat,
      'fiber': fiber,
      'date': date,
    };
  }

  factory FoodEntry.fromMap(Map<String, dynamic> map) {
    return FoodEntry(
      id: map['id'] as int?,
      mealType: map['mealType'] as String,
      foodName: map['foodName'] as String,
      calories: map['calories'] as int,
      protein: map['protein'] as int,
      carbs: map['carbs'] as int,
      fat: map['fat'] as int,
      fiber: map['fiber'] as int,
      date: map['date'] as String,
    );
  }
}