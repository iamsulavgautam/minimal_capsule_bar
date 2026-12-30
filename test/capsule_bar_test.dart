import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:minimal_capsule_bar/minimal_capsule_bar.dart';

const _items = [
  CapsuleBarItem(
    icon: Icon(Icons.home_outlined),
    selectedIcon: Icon(Icons.home),
    label: 'Home',
  ),
  CapsuleBarItem(icon: Icon(Icons.search), label: 'Search'),
  CapsuleBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
];

Widget _app({
  int selected = 0,
  ValueChanged<int>? onSelected,
  CapsuleBarStyle? style,
  Brightness brightness = Brightness.light,
  MediaQueryData media = const MediaQueryData(size: Size(800, 600)),
}) => MaterialApp(
  theme: ThemeData(brightness: brightness),
  home: MediaQuery(
    data: media,
    child: Scaffold(
      extendBody: true,
      bottomNavigationBar: CapsuleBar(
        items: _items,
        selectedIndex: selected,
        onSelected: onSelected ?? (_) {},
        style: style,
      ),
    ),
  ),
);

/// The visible capsule, without the margin around it.
final _capsule = find.descendant(
  of: find.byType(CapsuleBar),
  matching: find.byType(ClipRRect),
);

Color? _labelColor(WidgetTester tester, String label) =>
    tester.renderObject<RenderParagraph>(find.text(label)).text.style?.color;

void main() {
  testWidgets('reports the tapped item', (tester) async {
    final taps = <int>[];
    await tester.pumpWidget(_app(onSelected: taps.add));

    await tester.tap(find.text('Profile'));
    await tester.tap(find.text('Home'));

    expect(taps, [2, 0]);
  });

  testWidgets('selectedIcon replaces icon only while selected', (tester) async {
    await tester.pumpWidget(_app());
    expect(find.byIcon(Icons.home), findsOneWidget);

    await tester.pumpWidget(_app(selected: 1));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.home), findsNothing);
    expect(find.byIcon(Icons.home_outlined), findsOneWidget);
  });

  testWidgets('follows the theme brightness', (tester) async {
    await tester.pumpWidget(_app());
    expect(_labelColor(tester, 'Home'), CapsuleBarStyle.light.selectedColor);
    expect(
      _labelColor(tester, 'Search'),
      CapsuleBarStyle.light.unselectedColor,
    );

    await tester.pumpWidget(_app(brightness: Brightness.dark));
    await tester.pumpAndSettle();
    expect(_labelColor(tester, 'Home'), CapsuleBarStyle.dark.selectedColor);
  });

  testWidgets('style overrides the defaults', (tester) async {
    const teal = Color(0xFF008080);
    await tester.pumpWidget(
      _app(
        style: CapsuleBarStyle.light.copyWith(
          selectedColor: teal,
          height: 72,
          maxWidth: 300,
        ),
      ),
    );

    expect(_labelColor(tester, 'Home'), teal);
    expect(tester.getSize(_capsule), const Size(300, 72));
  });

  testWidgets('stops growing at maxWidth and stays centred', (tester) async {
    await tester.pumpWidget(_app());
    final rect = tester.getRect(_capsule);
    expect(rect.width, 480);
    expect(rect.center.dx, 400);
  });

  testWidgets('sits above the home indicator', (tester) async {
    const inset = EdgeInsets.only(bottom: 34);
    await tester.pumpWidget(
      _app(
        media: const MediaQueryData(
          size: Size(800, 600),
          padding: inset,
          viewPadding: inset,
        ),
      ),
    );
    final rect = tester.getRect(_capsule);
    expect(rect.bottom, 600 - 34);
    expect(rect.height, 64);
  });

  testWidgets('shortens the animation for reduced motion', (tester) async {
    Duration? duration() => tester
        .widget<NavigationBar>(find.byType(NavigationBar))
        .animationDuration;

    await tester.pumpWidget(_app());
    expect(duration(), const Duration(milliseconds: 200));

    await tester.pumpWidget(
      _app(
        media: const MediaQueryData(
          size: Size(800, 600),
          disableAnimations: true,
        ),
      ),
    );
    expect(duration(), const Duration(milliseconds: 100));
  });

  testWidgets('works without Material localizations or theme', (tester) async {
    await tester.pumpWidget(
      WidgetsApp(
        color: const Color(0xFF000000),
        builder: (_, _) => Overlay(
          initialEntries: [
            OverlayEntry(
              builder: (_) => CapsuleBar(
                items: _items,
                selectedIndex: 0,
                onSelected: (_) {},
              ),
            ),
          ],
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    expect(find.text('Home'), findsOneWidget);
  });

  testWidgets('meets tap target and label guidelines', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(_app());
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
    handle.dispose();
  });

  test('copyWith keeps everything it is not given', () {
    const base = CapsuleBarStyle.dark;
    final copy = base.copyWith(blur: 5);
    expect(copy.blur, 5);
    expect(copy.backgroundColor, base.backgroundColor);
    expect(copy.margin, base.margin);
    expect(copy.selectedLabelStyle, base.selectedLabelStyle);
  });
}
