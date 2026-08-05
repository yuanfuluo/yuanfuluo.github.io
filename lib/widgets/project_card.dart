import 'package:flutter/material.dart';

import '../models/project.dart';
import '../theme.dart';
import 'launch.dart';

class ProjectCard extends StatelessWidget {
  const ProjectCard({super.key, required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isWide = isWideLayout(context);

    final info = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                project.iconAsset,
                width: 64,
                height: 64,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    project.name,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final framework in project.stack)
                        _StackChip(label: framework),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Text(
          project.summary,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            height: 1.55,
          ),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final link in project.links)
              OutlinedButton.icon(
                onPressed: () => openUrl(context, link.url),
                icon: Icon(_iconFor(link.kind), size: 18),
                label: Text(link.label ?? _labelFor(link.kind)),
              ),
          ],
        ),
      ],
    );

    final shot = _Screenshot(project: project);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: isWide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(child: info),
                const SizedBox(width: 32),
                shot,
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [info, const SizedBox(height: 28), Center(child: shot)],
            ),
    );
  }

  static IconData _iconFor(LinkKind kind) => switch (kind) {
    LinkKind.appStore => Icons.apple,
    LinkKind.playStore => Icons.shop_outlined,
    LinkKind.web => Icons.open_in_new,
  };

  static String _labelFor(LinkKind kind) => switch (kind) {
    LinkKind.appStore => 'App Store',
    LinkKind.playStore => 'Google Play',
    LinkKind.web => 'Website',
  };
}

class _StackChip extends StatelessWidget {
  const _StackChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelMedium?.copyWith(
          color: theme.colorScheme.onPrimaryContainer,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}

/// Phone-shaped screenshot, or a branded tile when no screenshot is available.
class _Screenshot extends StatelessWidget {
  const _Screenshot({required this.project});

  static const _width = 180.0;
  static const _height = 356.0;

  final Project project;

  @override
  Widget build(BuildContext context) {
    final asset = project.screenshotAsset;

    return Container(
      width: _width,
      height: _height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 28,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: asset != null
            ? Image.asset(asset, fit: BoxFit.cover)
            : _BrandTile(project: project),
      ),
    );
  }
}

class _BrandTile extends StatelessWidget {
  const _BrandTile({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final accent = project.accent != null
        ? Color(project.accent!)
        : Theme.of(context).colorScheme.primary;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [accent, Color.lerp(accent, Colors.black, 0.55)!],
        ),
      ),
      child: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Image.asset(
            project.iconAsset,
            width: 104,
            height: 104,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
