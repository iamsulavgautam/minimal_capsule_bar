# minimal_capsule_bar

A minimal, frosted capsule bottom navigation bar that floats above your content.
It is the bar I built for my own app, cleaned up so you can use it in yours.

<p>
  <img src="https://raw.githubusercontent.com/iamsulavgautam/minimal_capsule_bar/main/screenshots/light.png" width="280" alt="The bar in light mode">
  <img src="https://raw.githubusercontent.com/iamsulavgautam/minimal_capsule_bar/main/screenshots/dark.png" width="280" alt="The bar in dark mode">
</p>

- Blurs whatever scrolls behind it
- Light and dark styles that follow your theme
- Clears the home indicator, and stops growing on tablets and in landscape
- Shortens its animation when the device asks for reduced motion
- Works with any icon widget
- Works in `MaterialApp`, `CupertinoApp` and `WidgetsApp`

## Install

```sh
flutter pub add minimal_capsule_bar
```

Requires Flutter 3.44 or later.

## Use

```dart
import 'package:minimal_capsule_bar/minimal_capsule_bar.dart';

Scaffold(
  extendBody: true, // lets the page scroll behind the bar
  body: pages[index],
  bottomNavigationBar: CapsuleBar(
    selectedIndex: index,
    onSelected: (i) => setState(() => index = i),
    items: const [
      CapsuleBarItem(
        icon: Icon(Icons.home_outlined),
        selectedIcon: Icon(Icons.home), // optional
        label: 'Home',
      ),
      CapsuleBarItem(icon: Icon(Icons.search), label: 'Search'),
      CapsuleBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
    ],
  ),
)
```

Without `extendBody: true` there is nothing behind the bar to blur.

## Style

Leave `style` out to follow light and dark mode. To change something in both,
start from the current one:

```dart
CapsuleBar(
  style: CapsuleBarStyle.of(context).copyWith(
    selectedColor: Theme.of(context).colorScheme.primary,
    indicatorColor: Theme.of(context).colorScheme.primaryContainer,
  ),
  // ...
)
```

`CapsuleBarStyle.light` and `CapsuleBarStyle.dark` are there if you want to fix
one of them.

| Property | Default |
| --- | --- |
| `backgroundColor`, `borderColor`, `indicatorColor` | From the light or dark style |
| `selectedColor`, `unselectedColor`, `focusColor` | From the light or dark style |
| `height` | 64 |
| `maxWidth` | 480 |
| `margin` | 16 at the sides, 12 above and below |
| `borderRadius` | 26 |
| `blur` | 20 |
| `shadows` | One soft shadow |
| `iconSize` | 24 |
| `labelStyle`, `selectedLabelStyle` | 12, regular and semibold, in your app's font |
| `animationDuration` | 200 ms |

If your app still imports `package:flutter/material.dart`, the bar cannot see
its theme and follows the device's light or dark mode instead. Pass a `style` to
choose one yourself.

## Tips

Hide the bar while the keyboard is open:

```dart
bottomNavigationBar: MediaQuery.viewInsetsOf(context).bottom > 0
    ? null
    : CapsuleBar(/* ... */),
```

Add a light tap when the tab changes:

```dart
onSelected: (i) {
  HapticFeedback.selectionClick();
  setState(() => index = i);
},
```

The [example](example/lib/main.dart) does both.

## License

MIT
