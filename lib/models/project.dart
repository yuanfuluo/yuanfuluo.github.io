/// A shipped product, with the store links it can be downloaded from.
class Project {
  const Project({
    required this.name,
    required this.iconAsset,
    required this.summary,
    required this.stack,
    required this.links,
    this.screenshotAsset,
    this.accent,
  });

  final String name;
  final String iconAsset;

  /// Frameworks the product was built with.
  final List<String> stack;

  /// One-line description, condensed from the product's own store or landing page.
  final String summary;

  /// Fallback tint used when [screenshotAsset] is null.
  final int? accent;

  final String? screenshotAsset;
  final List<ProjectLink> links;
}

enum LinkKind { appStore, playStore, web }

class ProjectLink {
  const ProjectLink(this.kind, this.url, {this.label});

  final LinkKind kind;
  final String url;

  /// Overrides the default label for [kind].
  final String? label;

  String get displayLabel {
    if (label != null) return label!;
    return switch (kind) {
      LinkKind.appStore => 'App Store',
      LinkKind.playStore => 'Google Play',
      LinkKind.web => 'Website',
    };
  }
}
