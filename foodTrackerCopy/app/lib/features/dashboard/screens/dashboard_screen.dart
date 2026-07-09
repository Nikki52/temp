import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_helper.dart';
import '../../../data/repositories/food_repository.dart';
import '../../../data/repositories/water_repository.dart';
import '../../meals/screens/add_meal_screen.dart';
import '../widgets/calories_card.dart';
import '../widgets/greeting_section.dart';
import '../widgets/macro_card.dart';
import '../widgets/meal_section.dart';
import '../widgets/nutrition_insights.dart';
import '../widgets/section_title.dart';
import '../widgets/water_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final _foodRepo = FoodRepository();
  final _waterRepo = WaterRepository();

  bool _loading = true;

  int _calories = 0;
  int _protein = 0;
  int _carbs = 0;
  int _fat = 0;
  int _fiber = 0;
  double _water = 0.0;
  int _mealsLogged = 0;

  int _breakfastCalories = 0;
  int _lunchCalories = 0;
  int _dinnerCalories = 0;
  int _snacksCalories = 0;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final today = DateHelper.todayKey();

    final totals = await _foodRepo.getTotalsForDate(today);
    final waterTotal = await _waterRepo.getTotalForDate(today);
    final allEntries = await _foodRepo.getEntriesForDate(today);

    int breakfast = 0, lunch = 0, dinner = 0, snacks = 0;
    for (final entry in allEntries) {
      switch (entry.mealType) {
        case "Breakfast":
          breakfast += entry.calories;
          break;
        case "Lunch":
          lunch += entry.calories;
          break;
        case "Dinner":
          dinner += entry.calories;
          break;
        case "Snacks":
          snacks += entry.calories;
          break;
      }
    }

    setState(() {
      _calories = totals['calories'] ?? 0;
      _protein = totals['protein'] ?? 0;
      _carbs = totals['carbs'] ?? 0;
      _fat = totals['fat'] ?? 0;
      _fiber = totals['fiber'] ?? 0;
      _water = waterTotal;
      _mealsLogged = allEntries.length;

      _breakfastCalories = breakfast;
      _lunchCalories = lunch;
      _dinnerCalories = dinner;
      _snacksCalories = snacks;

      _loading = false;
    });
  }

  Future<void> _openAddMeal() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddMealScreen()),
    );

    if (result == true) {
      _loadData(); // refresh dashboard after saving a meal
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddMeal,
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      appBar: AppBar(
        title: const Text('FoodTracker'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: AppColors.background,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadData,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),

                    const GreetingSection(),

                    const SizedBox(height: 30),

                    CaloriesCard(
                      consumed: _calories,
                    ),

                    const SizedBox(height: 24),

                    Row(
                      children: [
                        Expanded(
                          child: MacroCard(
                            title: "Protein",
                            emoji: "💪",
                            consumed: _protein,
                            target: 150,
                            color: AppColors.protein,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: MacroCard(
                            title: "Carbs",
                            emoji: "🍚",
                            consumed: _carbs,
                            target: 220,
                            color: AppColors.carbs,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    Row(
                      children: [
                        Expanded(
                          child: MacroCard(
                            title: "Fat",
                            emoji: "🥑",
                            consumed: _fat,
                            target: 60,
                            color: AppColors.fat,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: MacroCard(
                            title: "Fiber",
                            emoji: "🌾",
                            consumed: _fiber,
                            target: 35,
                            color: AppColors.fiber,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    WaterCard(
                      consumed: _water,
                    ),

                    const SizedBox(height: 30),

                    const SectionTitle(title: "Today's Meals"),

                    const SizedBox(height: 12),

                    MealSection(
                      mealName: "Breakfast",
                      emoji: "🍳",
                      calories: _breakfastCalories,
                    ),

                    const SizedBox(height: 12),

                    MealSection(
                      mealName: "Lunch",
                      emoji: "🍛",
                      calories: _lunchCalories,
                    ),

                    const SizedBox(height: 12),

                    MealSection(
                      mealName: "Dinner",
                      emoji: "🍽️",
                      calories: _dinnerCalories,
                    ),

                    const SizedBox(height: 12),

                    MealSection(
                      mealName: "Snacks",
                      emoji: "🍎",
                      calories: _snacksCalories,
                    ),

                    const SizedBox(height: 30),

                    NutritionInsights(
                      proteinConsumed: _protein,
                      proteinTarget: 150,
                      fiberConsumed: _fiber,
                      fiberTarget: 35,
                      waterConsumed: _water,
                      waterTarget: 3.0,
                      mealsLogged: _mealsLogged,
                    ),

                    const SizedBox(height: 90),
                  ],
                ),
              ),
            ),
    );
  }
}