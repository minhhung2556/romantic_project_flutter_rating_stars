## [2.0.0] - 09/12/2026

* **Breaking Changes**:
  * Requires Flutter 3.47.0 or newer and Dart 3.13.0 or newer.
  * Migrated from `package:flutter/material.dart` to the standalone [`material_ui`](https://pub.dev/packages/material_ui) package, following the [official migration guide](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui). Apps must depend on `material_ui` (it is pulled in transitively).
* **Improvements**:
  * Verified with Flutter 3.50.1 (Dart 3.14.0).
  * Replaced deprecated `MaterialStateProperty` and `Color.withOpacity`; fixed all `flutter_lints` findings. `flutter analyze` reports no issues.
* **Fixed**:
  * `RatingStars` no longer throws an assertion when `starCount` is greater than 7 (the staggered star animation start is now clamped).
* **Tests**:
  * Added widget tests for `RatingStars`, including fractional values (0.5, 1.5, 3.5, 4.5).
* **Example**:
  * Migrated to `material_ui` and simplified the example app, now showing a scale of 10, a hidden label with custom colors and spacing, and a read-only and fractional ratings.
  * Aligned the bundle id to `com.romanticdeveloper.example` and kept only the Android, iOS and web platform folders.
  * Upgraded the Android project (Gradle 9.5.0, Android Gradle Plugin 9.3.1, Kotlin 2.4.20) to build with Flutter 3.50.1.

## [1.1.0] - 20/04/2024

* Breaking change: Migrate to Flutter 3.19.6
* [New] Support vertical axis.
* [New] Support z axis rotation.

## [1.0.3+4] - 25/06/2021

* Fix demo image.

## [1.0.3+3] - 17/06/2021

* Update README.

## [1.0.3+2] - 16/06/2021

* Update information.

## [1.0.3+1] - 04/06/2021

* Update documentation comments.

## [1.0.3] - 25/05/2021

* Fix bug: Calculate value when clicked on star items.
* Improve documentation.
* Rename to RatingStars.

## [1.0.2] - 13/05/2021

* Remove flutter_svg.

## [1.0.1] - 13/05/2021

* First release version.
