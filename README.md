# Romantic Project - Flutter Rating Stars

A rating bar that shows a row of stars for a score, with an optional value label. Stars can be tapped to change the value, drawn vertically, rotated, or replaced by your own widgets.

![Demo](./demo.gif)

## Features

- **Fractional fill:** the value fills the stars partially, for example `3.5` of `5` fills three and a half stars.
- **Tap to rate:** set `onValueChanged` and each star becomes tappable.
- **Animated:** stars pop in with an elastic animation when the value changes.
- **Horizontal or vertical:** switch the direction with `axis`.
- **Bring your own star:** build any widget with `starBuilder`, or use the bundled star image.
- **Value label:** shows `value/maxValue`, with its own color, radius, padding and text style.

## Usage samples

The [example](https://pub.dev/packages/flutter_rating_stars/example) shows the horizontal, vertical and rotated bars. The samples below cover options that the example does not show.

**Use a different scale (for example 0 to 10 with five stars)**

```dart
RatingStars(
  value: score,
  maxValue: 10,
  starCount: 5,
  onValueChanged: (v) => setState(() => score = v), // tapping the 3rd star gives 6.0
)
```

**Show only the stars, without the label**

```dart
RatingStars(
  value: 4,
  valueLabelVisibility: false,
)
```

**Hide the max value in the label**

```dart
RatingStars(
  value: 4,
  maxValueVisibility: false, // shows "4.0" instead of "4.0/5.0"
)
```

## Customization

`RatingStars`

| Parameter | Type | Default | Description |
|---|---|---|---|
| `value` | `double` | `0` | Current value, from `0` to `maxValue`. |
| `maxValue` | `double` | `5` | The value when all stars are filled. |
| `starCount` | `int` | `5` | Number of stars. |
| `starSize` | `double` | `20` | Width and height of each star. |
| `starSpacing` | `double` | `2` | Space between stars. |
| `starColor` | `Color` | `Colors.yellow` | Color of the filled part. |
| `starOffColor` | `Color` | `Color(0xffe7e8ea)` | Color of the part that `value` does not reach. |
| `starBuilder` | `Widget Function(int index, Color? color)?` | `null` | Builds your own star. `null` uses the bundled star image. |
| `onValueChanged` | `Function(double value)?` | `null` | Called with `(tapped star index + 1) * maxValue / starCount`. `null` makes the stars not tappable. |
| `animationDuration` | `Duration` | `Duration.zero` | Duration of the fill animation when `value` changes. It is scaled by `value / maxValue`. |
| `axis` | `Axis` | `Axis.horizontal` | Direction of the stars. |
| `angle` | `double` | `0.0` | Rotation of every star around the z-axis, in degrees. |
| `valueLabelVisibility` | `bool` | `true` | Shows or hides the value label. |
| `maxValueVisibility` | `bool` | `true` | Shows or hides `/maxValue` in the label. |
| `valueLabelColor` | `Color` | `Color(0xff9b9b9b)` | Background color of the label. |
| `valueLabelTextStyle` | `TextStyle` | white, 12, weight 400 | Text style of the label. |
| `valueLabelRadius` | `double` | `10` | Corner radius of the label. |
| `valueLabelPadding` | `EdgeInsets` | `symmetric(vertical: 1, horizontal: 8)` | Padding inside the label. |
| `valueLabelMargin` | `EdgeInsets` | `only(right: 8)` | Margin around the label. |

## Development environment

```
Flutter 3.50.1 (channel stable), Dart 3.14.0
```

Requires Flutter >= 3.47.0. This package uses [`material_ui`](https://pub.dev/packages/material_ui) instead of `package:flutter/material.dart`. If your app still imports `package:flutter/material.dart`, see the [migration guide](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui).
