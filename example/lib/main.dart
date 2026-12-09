import 'package:flutter_rating_stars/flutter_rating_stars.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const ExampleApp());

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(title: 'Rating Stars', home: ExamplePage());
  }
}

class ExamplePage extends StatefulWidget {
  const ExamplePage({super.key});

  @override
  State<ExamplePage> createState() => _ExamplePageState();
}

class _ExamplePageState extends State<ExamplePage> {
  double _value = 3.5;

  void _onValueChanged(double value) => setState(() => _value = value);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rating Stars')),
      body: Padding(
        padding: const EdgeInsets.all(36),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Horizontal example'),
            RatingStars(
              value: _value,
              onValueChanged: _onValueChanged,
              starBuilder: (index, color) =>
                  Icon(Icons.accessibility_new, color: color),
              animationDuration: const Duration(milliseconds: 1000),
            ),
            const Divider(height: 24),
            const Text('Vertical example'),
            RatingStars(
              axis: Axis.vertical,
              value: _value,
              onValueChanged: _onValueChanged,
              animationDuration: const Duration(milliseconds: 1000),
            ),
            const Divider(height: 24),
            const Text('Rotate example'),
            RatingStars(
              value: _value,
              onValueChanged: _onValueChanged,
              animationDuration: const Duration(milliseconds: 1000),
              angle: 12,
            ),
          ],
        ),
      ),
    );
  }
}
