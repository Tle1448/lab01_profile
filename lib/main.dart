// lib/main.dart
import 'package:flutter/material.dart';

import 'grade.dart';

const studentId = '67103382';

// Wider than this: show the cards in one row.
const double breakpoint = 600;

// Sample data. Keep the list from your starter if it is different.
const students = [
  Student(name: 'Naphat', score: 85),
  Student(name: 'Paramas', score: 79),
  Student(
    name: 'Supitcha Wongsawat-Rattanaporn Na Ayutthaya',
    score: 49.5,
  ),
];

void main() {
  runApp(const MaterialApp(home: GradePage(items: students)));
}

class GradePage extends StatelessWidget {
  const GradePage({super.key, required this.items});

  final List<Student> items;

  @override
  Widget build(BuildContext context) {
    final avg = average(items);
    return Scaffold(
      appBar: AppBar(title: const Text('Lab L2 · $studentId')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Average: ${avg.toStringAsFixed(1)} · ${gradeFor(avg)}'),
            const SizedBox(height: 16),
            Expanded(
              child: LayoutBuilder(
                builder: (context, box) {
                  final cards = [
                    for (final s in items) ResultCard(student: s),
                  ];
                  if (box.maxWidth > breakpoint) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [for (final c in cards) Expanded(child: c)],
                    );
                  }
                  return Column(children: cards);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ResultCard extends StatelessWidget {
  const ResultCard({super.key, required this.student});

  final Student student;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(child: Text(student.grade)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(student.displayName),
                  Text('Score: ${student.score.toStringAsFixed(1)}'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}