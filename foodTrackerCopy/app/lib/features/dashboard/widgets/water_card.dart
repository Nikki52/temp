import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';

class WaterCard extends StatelessWidget {
  final double consumed;
  final double target;

  const WaterCard({
    super.key,
    this.consumed = 0.0,
    this.target = 3.0,
  });

  @override
  Widget build(BuildContext context) {
    final progress = target == 0 ? 0.0 : consumed / target;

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
            "💧 Water",
            style: AppTextStyles.title,
          ),

          const SizedBox(height: 8),

          Text(
            "${consumed.toStringAsFixed(1)} / ${target.toStringAsFixed(1)} L",
            style: AppTextStyles.body,
          ),

          const SizedBox(height: 12),

          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              minHeight: 10,
              backgroundColor: AppColors.water.withOpacity(0.15),
              color: AppColors.water,
            ),
          ),
        ],
      ),
    );
  }
}