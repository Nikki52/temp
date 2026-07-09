import 'package:flutter/material.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';

class MacroCard extends StatelessWidget {
  final String title;
  final String emoji;
  final int consumed;
  final int target;
  final Color color;

  const MacroCard({
    super.key,
    required this.title,
    required this.emoji,
    required this.consumed,
    required this.target,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final progress = target == 0 ? 0.0 : consumed / target;

    return Container(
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
          Text(
            "$emoji $title",
            style: AppTextStyles.title,
          ),

          const SizedBox(height: 8),

          Text(
            "$consumed / $target g",
            style: AppTextStyles.body,
          ),

          const SizedBox(height: 10),

          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              minHeight: 8,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}