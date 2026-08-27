import 'package:flutter/material.dart';

void main() {
  runApp(const AlignmentApp());
}

class AlignmentApp extends StatelessWidget {
  const AlignmentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task 3 Alignment Examples',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const RowCrossBaselineExample(),
    );
  }
}

class RowCrossBaselineExample extends StatelessWidget {
  const RowCrossBaselineExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task 3 - Otero'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: const [
            _LabelBox(label: 'RED', color: Colors.red, fontSize: 9),
            _LabelBox(label: 'GREEN', color: Colors.green, fontSize: 8),
            _LabelBox(label: 'BLUE', color: Colors.blue, fontSize: 7),
          ],
        ),
      ),
    );
  }
}

class _LabelBox extends StatelessWidget {
  const _LabelBox({
    required this.label,
    required this.color,
    required this.fontSize,
  });

  final String label;
  final Color color;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: color,
      child: Text(
        label,
        style: TextStyle(fontSize: fontSize, color: Colors.black),
      ),
    );
  }
}

class _ColorBlock extends StatelessWidget {
  const _ColorBlock({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: ColoredBox(color: color),
    );
  }
}
