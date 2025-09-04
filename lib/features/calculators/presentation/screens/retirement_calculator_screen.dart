import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RetirementCalculatorScreen extends ConsumerWidget {
  const RetirementCalculatorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Retirement Calculator'),
      ),
      body: const Center(
        child: Text('Retirement Calculator - Coming Soon'),
      ),
    );
  }
}