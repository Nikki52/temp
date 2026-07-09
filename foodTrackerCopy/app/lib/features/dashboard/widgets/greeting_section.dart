import 'package:flutter/material.dart';

import '../../../core/theme/app_text_styles.dart';

class GreetingSection extends StatelessWidget {
  const GreetingSection({super.key});

  String _greeting() {
    final hour = DateTime.now().hour;

    if (hour < 12) {
      return "Good Morning 👋";
    } else if (hour < 17) {
      return "Good Afternoon ☀️";
    } else if (hour < 21) {
      return "Good Evening 🌇";
    }

    return "Good Night 🌙";
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _greeting(),
          style: AppTextStyles.heading,
        ),
        const SizedBox(height: 8),
        const Text(
          "Let's track your nutrition today.",
          style: AppTextStyles.subtitle,
        ),
      ],
    );
  }
}