import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import 'capsule_bar_item.dart';
import 'capsule_bar_style.dart';

const _transparent = Color(0x00000000);
const _reducedMotion = Duration(milliseconds: 100);

/// A frosted capsule tab bar that floats above the home indicator.
///
/// Give it to [Scaffold.bottomNavigationBar] and set [Scaffold.extendBody], so
/// that the page scrolls behind the bar and there is something to blur:
///
/// ```dart
/// Scaffold(
///   extendBody: true,
///   body: pages[index],
///   bottomNavigationBar: CapsuleBar(
///     selectedIndex: index,
///     onSelected: (i) => setState(() => index = i),
///     items: const [
///       CapsuleBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
///       CapsuleBarItem(icon: Icon(Icons.search), label: 'Search'),
///     ],
///   ),
/// )
/// ```
class CapsuleBar extends StatelessWidget {
  /// Creates a bar with at least two [items].
  const CapsuleBar({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
    this.style,
  }) : assert(items.length >= 2, 'A CapsuleBar needs at least two items.'),
       assert(
         selectedIndex >= 0 && selectedIndex < items.length,
         'selectedIndex must point at one of the items.',
       );

  /// The destinations, from start to end. Three to five fit a phone best.
  final List<CapsuleBarItem> items;

  /// Index in [items] of the current destination.
  final int selectedIndex;

  /// Called with the index of the tapped item, including the current one.
  final ValueChanged<int> onSelected;

  /// Defaults to [CapsuleBarStyle.of], which follows light and dark mode.
  final CapsuleBarStyle? style;

  @override
  Widget build(BuildContext context) {
    final style = this.style ?? CapsuleBarStyle.of(context);
    final margin = style.margin;
    return Padding(
      padding: margin.copyWith(
        bottom: math.max(
          MediaQuery.viewPaddingOf(context).bottom,
          margin.bottom,
        ),
      ),
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: style.maxWidth),
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: style.borderRadius,
              boxShadow: style.shadows,
            ),
            child: DecoratedBox(
              position: DecorationPosition.foreground,
              decoration: BoxDecoration(
                borderRadius: style.borderRadius,
                border: Border.all(color: style.borderColor),
              ),
              child: ClipRRect(
                borderRadius: style.borderRadius,
                child: BackdropFilter(
                  filter: ui.ImageFilter.blur(
                    sigmaX: style.blur,
                    sigmaY: style.blur,
                  ),
                  child: _destinations(context, style),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _destinations(BuildContext context, CapsuleBarStyle style) {
    final reduceMotion =
        MediaQuery.disableAnimationsOf(context) &&
        style.animationDuration > _reducedMotion;
    // The capsule already clears the screen edges, so NavigationBar must not
    // pad its content for them a second time.
    final bar = MediaQuery.removePadding(
      context: context,
      removeLeft: true,
      removeTop: true,
      removeRight: true,
      removeBottom: true,
      child: NavigationBarTheme(
        data: _theme(style),
        child: NavigationBar(
          selectedIndex: selectedIndex,
          onDestinationSelected: onSelected,
          animationDuration: reduceMotion
              ? _reducedMotion
              : style.animationDuration,
          destinations: [
            for (final item in items)
              NavigationDestination(
                icon: item.icon,
                selectedIcon: item.selectedIcon,
                label: item.label,
                tooltip: item.tooltip,
              ),
          ],
        ),
      ),
    );
    // NavigationBar needs these to announce "Tab 1 of 3". Apps built on
    // CupertinoApp, WidgetsApp or flutter/material.dart do not provide them.
    final localized =
        Localizations.of<MaterialLocalizations>(
          context,
          MaterialLocalizations,
        ) !=
        null;
    if (localized) return bar;
    return Localizations.override(
      context: context,
      delegates: const [DefaultMaterialLocalizations.delegate],
      child: bar,
    );
  }

  NavigationBarThemeData _theme(CapsuleBarStyle style) {
    bool selected(Set<WidgetState> states) =>
        states.contains(WidgetState.selected);
    Color tint(Set<WidgetState> states) =>
        selected(states) ? style.selectedColor : style.unselectedColor;
    return NavigationBarThemeData(
      height: style.height,
      elevation: 0,
      backgroundColor: style.backgroundColor,
      surfaceTintColor: _transparent,
      shadowColor: _transparent,
      indicatorColor: style.indicatorColor,
      indicatorShape: const StadiumBorder(),
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      overlayColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.focused)
            ? style.focusColor
            : _transparent,
      ),
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(size: style.iconSize, color: tint(states)),
      ),
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) =>
            (selected(states) ? style.selectedLabelStyle : style.labelStyle)
                .copyWith(color: tint(states)),
      ),
    );
  }
}
