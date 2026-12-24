import 'package:flutter/material.dart';
import 'package:profile_card_app/theme/app_theme.dart';

/// Rounded Material 3 chip used to display an individual technical skill.
class SkillChip extends StatelessWidget {
  const SkillChip({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: ShapeDecoration(
        color: AppTheme.primarySoft,
        shape: StadiumBorder(
          side: BorderSide(
            color: AppTheme.primaryBorder.withValues(alpha: 0.9),
            width: 1,
          ),
        ),
      ),
      child: Text(
        label,
        style: textTheme.labelMedium?.copyWith(color: AppTheme.primary),
      ),
    );
  }
}
