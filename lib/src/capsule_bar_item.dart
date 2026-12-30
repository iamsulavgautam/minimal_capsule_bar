import 'package:flutter/widgets.dart';

/// One destination in a `CapsuleBar`.
@immutable
class CapsuleBarItem {
  /// Creates a destination with an [icon] above its [label].
  const CapsuleBarItem({
    required this.icon,
    required this.label,
    this.selectedIcon,
    this.tooltip,
  });

  /// Usually an [Icon], but any widget that reads the surrounding [IconTheme]
  /// takes its size and colour from the bar's style.
  final Widget icon;

  /// Replaces [icon] while this item is selected.
  final Widget? selectedIcon;

  /// The text below the icon.
  final String label;

  /// Shown on long press. Defaults to [label]; pass an empty string for none.
  final String? tooltip;
}
