import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class InflationCalculatorScreen extends ConsumerWidget {
  const InflationCalculatorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inflation Calculator'),
      ),
      body: const Center(
        child: Text('Inflation Calculator - Coming Soon'),
      ),
    );
  }
}