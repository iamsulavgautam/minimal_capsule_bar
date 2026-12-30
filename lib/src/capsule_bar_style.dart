import 'package:material_ui/material_ui.dart';

/// How a `CapsuleBar` looks.
///
/// Start from [light], [dark] or [CapsuleBarStyle.of] and change what you need
/// with [copyWith].
@immutable
class CapsuleBarStyle {
  /// Creates a style from scratch. Everything but the colours has a default.
  const CapsuleBarStyle({
    required this.backgroundColor,
    required this.borderColor,
    required this.indicatorColor,
    required this.selectedColor,
    required this.unselectedColor,
    required this.focusColor,
    this.height = 64,
    this.maxWidth = 480,
    this.margin = const EdgeInsets.fromLTRB(16, 12, 16, 12),
    this.borderRadius = const BorderRadius.all(Radius.circular(26)),
    this.blur = 20,
    this.shadows = const [
      BoxShadow(
        color: Color.fromRGBO(0, 0, 0, 0.10),
        offset: Offset(0, 12),
        blurRadius: 40,
      ),
    ],
    this.iconSize = 24,
    this.labelStyle = const TextStyle(
      fontSize: 12,
      height: 16 / 12,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
      leadingDistribution: TextLeadingDistribution.even,
    ),
    this.selectedLabelStyle = const TextStyle(
      fontSize: 12,
      height: 16 / 12,
      fontWeight: FontWeight.w600,
      letterSpacing: 0,
      leadingDistribution: TextLeadingDistribution.even,
    ),
    this.animationDuration = const Duration(milliseconds: 200),
  });

  /// The style for the brightness of the current [Theme], or of the device when
  /// there is no [Theme].
  static CapsuleBarStyle of(BuildContext context) =>
      Theme.brightnessOf(context) == Brightness.dark ? dark : light;

  /// White glass with a blue selection.
  static const light = CapsuleBarStyle(
    backgroundColor: Color.fromRGBO(255, 255, 255, 0.92),
    borderColor: Color(0xFFD2D2D7),
    indicatorColor: Color(0xFFE8F2FD),
    selectedColor: Color(0xFF0066CC),
    unselectedColor: Color(0xFF66666B),
    focusColor: Color(0xFFE8E8ED),
  );

  /// Near-black glass with a blue selection.
  static const dark = CapsuleBarStyle(
    backgroundColor: Color.fromRGBO(28, 28, 30, 0.92),
    borderColor: Color(0xFF38383A),
    indicatorColor: Color(0xFF0B2A47),
    selectedColor: Color(0xFF4DA8FF),
    unselectedColor: Color(0xFFAEAEB2),
    focusColor: Color(0xFF3A3A3C),
  );

  /// Fill of the capsule. Keep it translucent, or the blur cannot be seen.
  final Color backgroundColor;

  /// The hairline around the capsule.
  final Color borderColor;

  /// The pill behind the selected icon.
  final Color indicatorColor;

  /// Icon and label of the selected item.
  final Color selectedColor;

  /// Icon and label of every other item.
  final Color unselectedColor;

  /// Drawn over an item that has keyboard focus.
  final Color focusColor;

  /// Height of the capsule, without [margin].
  final double height;

  /// The capsule stops growing here and is centred, for tablets and landscape.
  final double maxWidth;

  /// Space around the capsule. The bottom grows to clear the home indicator.
  final EdgeInsets margin;

  /// Corners of the capsule.
  final BorderRadius borderRadius;

  /// Strength of the background blur, as a sigma.
  final double blur;

  /// Shadows below the capsule.
  final List<BoxShadow> shadows;

  /// Size given to icons through [IconTheme].
  final double iconSize;

  /// Label of an unselected item. Its colour comes from [unselectedColor].
  final TextStyle labelStyle;

  /// Label of the selected item. Its colour comes from [selectedColor].
  final TextStyle selectedLabelStyle;

  /// How long the selection takes to move. Capped at 100 milliseconds when the
  /// device asks for reduced motion.
  final Duration animationDuration;

  /// A copy of this style with the given values replaced.
  CapsuleBarStyle copyWith({
    Color? backgroundColor,
    Color? borderColor,
    Color? indicatorColor,
    Color? selectedColor,
    Color? unselectedColor,
    Color? focusColor,
    double? height,
    double? maxWidth,
    EdgeInsets? margin,
    BorderRadius? borderRadius,
    double? blur,
    List<BoxShadow>? shadows,
    double? iconSize,
    TextStyle? labelStyle,
    TextStyle? selectedLabelStyle,
    Duration? animationDuration,
  }) {
    return CapsuleBarStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderColor: borderColor ?? this.borderColor,
      indicatorColor: indicatorColor ?? this.indicatorColor,
      selectedColor: selectedColor ?? this.selectedColor,
      unselectedColor: unselectedColor ?? this.unselectedColor,
      focusColor: focusColor ?? this.focusColor,
      height: height ?? this.height,
      maxWidth: maxWidth ?? this.maxWidth,
      margin: margin ?? this.margin,
      borderRadius: borderRadius ?? this.borderRadius,
      blur: blur ?? this.blur,
      shadows: shadows ?? this.shadows,
      iconSize: iconSize ?? this.iconSize,
      labelStyle: labelStyle ?? this.labelStyle,
      selectedLabelStyle: selectedLabelStyle ?? this.selectedLabelStyle,
      animationDuration: animationDuration ?? this.animationDuration,
    );
  }
}
