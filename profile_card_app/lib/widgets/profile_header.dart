import 'package:flutter/material.dart';
import 'package:profile_card_app/theme/app_theme.dart';

/// Displays the circular profile avatar, developer name, role, and short bio.
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.avatarAssetPath,
    required this.name,
    required this.role,
    required this.bio,
    this.avatarSize = 116,
  });

  final String avatarAssetPath;
  final String name;
  final String role;
  final String bio;
  final double avatarSize;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: avatarSize,
          height: avatarSize,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppTheme.primarySoft,
            border: Border.all(color: AppTheme.primaryBorder, width: 2),
            boxShadow: const [
              BoxShadow(
                color: AppTheme.cardShadow,
                blurRadius: 14,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: ClipOval(
            child: Image.asset(
              avatarAssetPath,
              fit: BoxFit.cover,
              semanticLabel: '$name profile photo',
            ),
          ),
        ),
        const SizedBox(height: 18),
        Text(name, textAlign: TextAlign.center, style: textTheme.headlineSmall),
        const SizedBox(height: 6),
        Text(role, textAlign: TextAlign.center, style: textTheme.titleMedium),
        const SizedBox(height: 12),
        Text(bio, textAlign: TextAlign.center, style: textTheme.bodyMedium),
      ],
    );
  }
}
