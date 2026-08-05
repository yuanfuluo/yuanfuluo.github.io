import 'package:flutter/material.dart';

import '../data/portfolio_data.dart';
import '../theme.dart';
import 'launch.dart';

class ProfileSection extends StatelessWidget {
  const ProfileSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isWide = MediaQuery.sizeOf(context).width >= kWideBreakpoint;

    final avatar = Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.primary.withValues(alpha: 0.22),
            blurRadius: 40,
            spreadRadius: 2,
          ),
        ],
      ),
      child: CircleAvatar(
        radius: isWide ? 84 : 64,
        backgroundImage: const AssetImage(Profile.avatarAsset),
      ),
    );

    final details = Column(
      crossAxisAlignment:
          isWide ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        Text(
          Profile.name,
          textAlign: isWide ? TextAlign.start : TextAlign.center,
          style: theme.textTheme.displaySmall?.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          Profile.alias,
          textAlign: isWide ? TextAlign.start : TextAlign.center,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 14),
        _IconLine(
          icon: Icons.place_outlined,
          label: Profile.location,
          center: !isWide,
        ),
        const SizedBox(height: 22),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: isWide ? WrapAlignment.start : WrapAlignment.center,
          children: [
            OutlinedButton.icon(
              onPressed: () => openUrl(context, Profile.linkedIn),
              icon: const Icon(Icons.business_center_outlined),
              label: const Text('LinkedIn'),
            ),
            OutlinedButton.icon(
              onPressed: () => openUrl(context, Profile.cake),
              icon: const Icon(Icons.description_outlined),
              label: const Text('Cake'),
            ),
            OutlinedButton.icon(
              onPressed: () => openUrl(context, 'mailto:${Profile.email}'),
              icon: const Icon(Icons.mail_outline),
              label: const Text('Contact'),
            ),
            OutlinedButton.icon(
              onPressed: () => openUrl(context, Profile.github),
              icon: const Icon(Icons.code),
              label: const Text('GitHub'),
            ),
          ],
        ),
      ],
    );

    if (!isWide) {
      return Column(
        children: [avatar, const SizedBox(height: 28), details],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        avatar,
        const SizedBox(width: 44),
        Expanded(child: details),
      ],
    );
  }
}

class _IconLine extends StatelessWidget {
  const _IconLine({
    required this.icon,
    required this.label,
    required this.center,
  });

  final IconData icon;
  final String label;
  final bool center;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Align(
      alignment: center ? Alignment.center : Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: theme.colorScheme.onSurfaceVariant),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              label,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
