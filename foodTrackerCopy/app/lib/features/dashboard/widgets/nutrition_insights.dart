import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';

class InsightItem {
  final String emoji;
  final String message;

  const InsightItem({
    required this.emoji,
    required this.message,
  });
}

class NutritionInsights extends StatelessWidget {
  final int proteinConsumed;
  final int proteinTarget;
  final int fiberConsumed;
  final int fiberTarget;
  final double waterConsumed;
  final double waterTarget;
  final int mealsLogged;

  const NutritionInsights({
    super.key,
    this.proteinConsumed = 0,
    this.proteinTarget = 150,
    this.fiberConsumed = 0,
    this.fiberTarget = 35,
    this.waterConsumed = 0.0,
    this.waterTarget = 3.0,
    this.mealsLogged = 0,
  });

  List<InsightItem> _generateInsights() {
    final List<InsightItem> insights = [];

    if (mealsLogged == 0) {
      insights.add(const InsightItem(
        emoji: "🍽️",
        message: "You haven't logged any meals today. Add your first meal to get started.",
      ));
    }

    final proteinRatio = proteinTarget == 0 ? 0 : proteinConsumed / proteinTarget;
    if (proteinRatio < 0.5) {
      insights.add(const InsightItem(
        emoji: "💪",
        message: "Protein intake is low today. Try adding eggs, paneer, or dal.",
      ));
    }

    final fiberRatio = fiberTarget == 0 ? 0 : fiberConsumed / fiberTarget;
    if (fiberRatio < 0.5) {
      insights.add(const InsightItem(
        emoji: "🌾",
        message: "Fiber is low. Add more vegetables, fruits, or whole grains.",
      ));
    }

    final waterRatio = waterTarget == 0 ? 0 : waterConsumed / waterTarget;
    if (waterRatio >= 1.0) {
      insights.add(const InsightItem(
        emoji: "💧",
        message: "Great job! You've hit your water goal for today.",
      ));
    } else if (waterRatio < 0.3) {
      insights.add(const InsightItem(
        emoji: "💧",
        message: "You're behind on water. Try to drink a glass now.",
      ));
    }

    if (insights.isEmpty) {
      insights.add(const InsightItem(
        emoji: "✅",
        message: "You're on track with your nutrition goals today. Keep it up!",
      ));
    }

    return insights;
  }

  @override
  Widget build(BuildContext context) {
    final insights = _generateInsights();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "🧠 Nutrition Insights",
            style: AppTextStyles.title,
          ),
          const SizedBox(height: 14),
          for (int i = 0; i < insights.length; i++) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  insights[i].emoji,
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    insights[i].message,
                    style: AppTextStyles.subtitle.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
            if (i != insights.length - 1) const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}