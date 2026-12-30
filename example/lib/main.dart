import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoIcons;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:minimal_capsule_bar/minimal_capsule_bar.dart';

void main() => runApp(const ExampleApp());

class ExampleApp extends StatefulWidget {
  const ExampleApp({super.key});

  @override
  State<ExampleApp> createState() => _ExampleAppState();
}

class _ExampleAppState extends State<ExampleApp> {
  bool _dark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Minimal Capsule Bar',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: const Color(0xFFF5F5F7)),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF000000),
      ),
      themeMode: _dark ? ThemeMode.dark : ThemeMode.light,
      home: HomeShell(onToggleTheme: () => setState(() => _dark = !_dark)),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.onToggleTheme});

  final VoidCallback onToggleTheme;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  static const _items = [
    CapsuleBarItem(icon: Icon(CupertinoIcons.house), label: 'Today'),
    CapsuleBarItem(icon: Icon(CupertinoIcons.calendar), label: 'Calendar'),
    CapsuleBarItem(icon: Icon(CupertinoIcons.person_2), label: 'Team'),
    CapsuleBarItem(
      icon: Icon(CupertinoIcons.checkmark_circle),
      label: 'Review',
    ),
    CapsuleBarItem(
      icon: Icon(CupertinoIcons.square_grid_2x2),
      label: 'Utilities',
    ),
  ];

  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
    return Scaffold(
      // Lets the page scroll behind the bar, so there is something to blur.
      extendBody: true,
      body: IndexedStack(
        index: _index,
        children: [
          for (final item in _items)
            _Page(title: item.label, onToggleTheme: widget.onToggleTheme),
        ],
      ),
      bottomNavigationBar: keyboardOpen
          ? null
          : CapsuleBar(
              items: _items,
              selectedIndex: _index,
              onSelected: (i) {
                HapticFeedback.selectionClick();
                setState(() => _index = i);
              },
            ),
    );
  }
}

class _Page extends StatelessWidget {
  const _Page({required this.title, required this.onToggleTheme});

  static const _gradients = [
    [Color(0xFF4DA8FF), Color(0xFF0066CC)],
    [Color(0xFFFFB84D), Color(0xFFFF6B3D)],
    [Color(0xFF63E6BE), Color(0xFF1B9A7A)],
    [Color(0xFFFF8FB1), Color(0xFFE0457B)],
    [Color(0xFFB79CFF), Color(0xFF6F4BD8)],
    [Color(0xFF7FE0F5), Color(0xFF2C9CC4)],
  ];

  final String title;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final background = Theme.of(context).scaffoldBackgroundColor;
    return CustomScrollView(
      primary: false,
      slivers: [
        SliverAppBar(
          pinned: true,
          centerTitle: false,
          toolbarHeight: 64,
          backgroundColor: background,
          surfaceTintColor: background,
          title: Text(
            title,
            style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w700),
          ),
          actions: [
            IconButton(
              tooltip: 'Switch theme',
              onPressed: onToggleTheme,
              icon: const Icon(CupertinoIcons.circle_lefthalf_fill),
            ),
          ],
        ),
        // Scaffold adds the bar's height to the bottom padding, so the last
        // row can always scroll clear of it.
        SliverSafeArea(
          top: false,
          sliver: SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverGrid.builder(
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 240,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
              ),
              itemCount: 24,
              itemBuilder: (_, i) => DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: _gradients[i % _gradients.length],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
