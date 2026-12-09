import 'package:flutter_rating_stars/flutter_rating_stars.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

Widget _star(int index, Color? color) => Icon(Icons.star, color: color);

void main() {
  group('RatingStars', () {
    testWidgets('renders the value label as value/max', (tester) async {
      await tester.pumpWidget(_wrap(const RatingStars(value: 3.5)));
      expect(find.text('3.5/5.0'), findsOneWidget);
    });

    testWidgets('hides the max value when maxValueVisibility is false', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(const RatingStars(value: 3.5, maxValueVisibility: false)),
      );
      expect(find.text('3.5'), findsOneWidget);
      expect(find.text('3.5/5.0'), findsNothing);
    });

    testWidgets('hides the label when valueLabelVisibility is false', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(const RatingStars(value: 3.5, valueLabelVisibility: false)),
      );
      expect(find.textContaining('3.5'), findsNothing);
    });

    testWidgets('builds starCount custom stars for each of the two layers', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(RatingStars(value: 2, starCount: 4, starBuilder: _star)),
      );
      // One layer for the off stars and one for the filled stars.
      expect(find.byIcon(Icons.star), findsNWidgets(8));
    });

    testWidgets('uses the bundled image when starBuilder is null', (
      tester,
    ) async {
      await tester.pumpWidget(_wrap(const RatingStars(value: 1, starCount: 3)));
      expect(find.byType(Image), findsNWidgets(6));
    });

    testWidgets('passes the star colors to starBuilder', (tester) async {
      final colors = <Color?>{};
      await tester.pumpWidget(
        _wrap(
          RatingStars(
            value: 1,
            starColor: const Color(0xff112233),
            starOffColor: const Color(0xff445566),
            starBuilder: (index, color) {
              colors.add(color);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(colors, {const Color(0xff112233), const Color(0xff445566)});
    });

    testWidgets('tapping a star reports value scaled to maxValue', (
      tester,
    ) async {
      double? changed;
      await tester.pumpWidget(
        _wrap(
          RatingStars(
            value: 0,
            maxValue: 12,
            starCount: 5,
            starSize: 30,
            starBuilder: _star,
            onValueChanged: (v) => changed = v,
          ),
        ),
      );
      await tester.tap(find.byType(ElevatedButton).at(2));
      expect(changed, closeTo(3 * 12 / 5, 1e-9));
    });

    testWidgets('stars are disabled without onValueChanged', (tester) async {
      await tester.pumpWidget(_wrap(RatingStars(value: 1, starBuilder: _star)));
      final buttons = tester.widgetList<ElevatedButton>(
        find.byType(ElevatedButton),
      );
      expect(buttons, isNotEmpty);
      expect(buttons.every((b) => b.onPressed == null), isTrue);
    });

    testWidgets('lays out horizontally by default and vertically on demand', (
      tester,
    ) async {
      Axis axisOf() => tester
          .widget<Flex>(
            find
                .descendant(
                  of: find.byType(RatingStars),
                  matching: find.byWidgetPredicate((w) => w is Flex),
                )
                .first,
          )
          .direction;

      await tester.pumpWidget(_wrap(RatingStars(value: 1, starBuilder: _star)));
      expect(axisOf(), Axis.horizontal);

      await tester.pumpWidget(
        _wrap(RatingStars(axis: Axis.vertical, value: 1, starBuilder: _star)),
      );
      expect(axisOf(), Axis.vertical);
    });

    testWidgets('applies the rotation angle in degrees', (tester) async {
      await tester.pumpWidget(
        _wrap(RatingStars(value: 1, angle: 90, starBuilder: _star)),
      );
      final rotates = tester
          .widgetList<Transform>(find.byType(Transform))
          .where((t) => t.transform.storage[1].abs() > 0.99);
      expect(rotates, isNotEmpty);
    });

    testWidgets('animates and settles when the value changes', (tester) async {
      await tester.pumpWidget(
        _wrap(
          RatingStars(
            value: 1,
            animationDuration: const Duration(milliseconds: 500),
            starBuilder: _star,
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.pumpWidget(
        _wrap(
          RatingStars(
            value: 4,
            animationDuration: const Duration(milliseconds: 500),
            starBuilder: _star,
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('4.0/5.0'), findsOneWidget);
    });

    testWidgets('clips the filled layer to value / maxValue', (tester) async {
      await tester.pumpWidget(
        _wrap(RatingStars(value: 2.5, starBuilder: _star)),
      );
      await tester.pumpAndSettle();
      final align = tester
          .widgetList<Align>(
            find.descendant(
              of: find.byType(ClipRect),
              matching: find.byType(Align),
            ),
          )
          .first;
      expect(align.widthFactor, closeTo(0.5, 1e-9));
    });
  });

  group('RatingStars fractional values', () {
    // value, expected label (toStringAsPrecision(2)), expected clip factor.
    const cases = <(double, String, double)>[
      (0.5, '0.50/5.0', 0.1),
      (1.5, '1.5/5.0', 0.3),
      (3.5, '3.5/5.0', 0.7),
      (4.5, '4.5/5.0', 0.9),
    ];

    for (final (value, label, factor) in cases) {
      testWidgets('value $value shows "$label" and clips at $factor', (
        tester,
      ) async {
        await tester.pumpWidget(
          _wrap(
            RatingStars(
              value: value,
              starBuilder: _star,
              animationDuration: const Duration(milliseconds: 500),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text(label), findsOneWidget);
        final align = tester
            .widgetList<Align>(
              find.descendant(
                of: find.byType(ClipRect),
                matching: find.byType(Align),
              ),
            )
            .first;
        expect(align.widthFactor, closeTo(factor, 1e-9));
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('clips along the vertical axis for a fractional value', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          RatingStars(value: 3.5, axis: Axis.vertical, starBuilder: _star),
        ),
      );
      await tester.pumpAndSettle();
      final align = tester
          .widgetList<Align>(
            find.descendant(
              of: find.byType(ClipRect),
              matching: find.byType(Align),
            ),
          )
          .first;
      expect(align.heightFactor, closeTo(0.7, 1e-9));
      expect(align.widthFactor, 1.0);
    });

    testWidgets('animates from one fractional value to another', (
      tester,
    ) async {
      Widget build(double v) => _wrap(
        RatingStars(
          value: v,
          starBuilder: _star,
          animationDuration: const Duration(milliseconds: 500),
        ),
      );
      await tester.pumpWidget(build(1.5));
      await tester.pumpAndSettle();
      await tester.pumpWidget(build(3.5));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pumpAndSettle();
      expect(find.text('3.5/5.0'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('reports a fractional value when maxValue is not the count', (
      tester,
    ) async {
      double? received;
      await tester.pumpWidget(
        _wrap(
          RatingStars(
            maxValue: 12,
            value: 1.5,
            starBuilder: _star,
            onValueChanged: (v) => received = v,
          ),
        ),
      );
      await tester.tap(find.byType(ElevatedButton).at(2));
      await tester.pumpAndSettle();
      // 3rd star of 5 on a scale of 12 -> 3 * 12 / 5 = 7.2
      expect(received, closeTo(7.2, 1e-9));
    });
  });

  testWidgets('renders many stars without throwing', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: RatingStars(
            maxValue: 10,
            starCount: 10,
            value: 10,
            animationDuration: Duration(milliseconds: 500),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
