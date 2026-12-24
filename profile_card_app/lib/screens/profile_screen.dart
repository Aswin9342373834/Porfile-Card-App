import 'package:flutter/material.dart';
import 'package:profile_card_app/data/profile_data.dart';
import 'package:profile_card_app/theme/app_theme.dart';
import 'package:profile_card_app/widgets/contact_buttons.dart';
import 'package:profile_card_app/widgets/profile_header.dart';
import 'package:profile_card_app/widgets/skill_chip.dart';

/// Main responsive screen displaying the developer portfolio profile card.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    this.profile = ProfileData.current,
    this.launchHandler,
  });

  final ProfileData profile;
  final UrlLaunchHandler? launchHandler;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final isWideLayout = constraints.maxWidth >= 680;
            final maxCardWidth = isWideLayout ? 760.0 : 440.0;
            final horizontalPadding = isWideLayout ? 32.0 : 20.0;

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: 24,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: (constraints.maxHeight - 48).clamp(
                    0.0,
                    double.infinity,
                  ),
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: maxCardWidth),
                    child: _ProfileCardContainer(
                      child: isWideLayout
                          ? _WideCardContent(
                              profile: profile,
                              launchHandler: launchHandler,
                            )
                          : _CompactCardContent(
                              profile: profile,
                              launchHandler: launchHandler,
                            ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ProfileCardContainer extends StatelessWidget {
  const _ProfileCardContainer({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.cardSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.cardBorder, width: 1),
        boxShadow: const [
          BoxShadow(
            color: AppTheme.cardShadow,
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _CompactCardContent extends StatelessWidget {
  const _CompactCardContent({
    required this.profile,
    required this.launchHandler,
  });

  final ProfileData profile;
  final UrlLaunchHandler? launchHandler;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ProfileHeader(
          avatarAssetPath: profile.avatarAssetPath,
          name: profile.name,
          role: profile.role,
          bio: profile.bio,
        ),
        const SizedBox(height: 20),
        const Divider(height: 1, color: AppTheme.cardBorder),
        const SizedBox(height: 20),
        _SkillsSection(skills: profile.skills),
        const SizedBox(height: 24),
        ContactButtons(
          email: profile.email,
          emailSubject: profile.emailSubject,
          linkedInUrl: profile.linkedInUrl,
          launchHandler: launchHandler,
        ),
      ],
    );
  }
}

class _WideCardContent extends StatelessWidget {
  const _WideCardContent({required this.profile, required this.launchHandler});

  final ProfileData profile;
  final UrlLaunchHandler? launchHandler;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 5,
          child: ProfileHeader(
            avatarAssetPath: profile.avatarAssetPath,
            name: profile.name,
            role: profile.role,
            bio: profile.bio,
            avatarSize: 108,
          ),
        ),
        const SizedBox(width: 28),
        Expanded(
          flex: 5,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _SkillsSection(skills: profile.skills),
              const SizedBox(height: 24),
              ContactButtons(
                email: profile.email,
                emailSubject: profile.emailSubject,
                linkedInUrl: profile.linkedInUrl,
                launchHandler: launchHandler,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SkillsSection extends StatelessWidget {
  const _SkillsSection({required this.skills});

  final List<String> skills;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'Skills',
          style: textTheme.labelMedium?.copyWith(
            color: AppTheme.muted,
            letterSpacing: 0.6,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: skills
              .map((skill) => SkillChip(label: skill))
              .toList(growable: false),
        ),
      ],
    );
  }
}
