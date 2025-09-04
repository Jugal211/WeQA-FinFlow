import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EmiCalculatorScreen extends ConsumerWidget {
  const EmiCalculatorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('EMI Calculator'),
      ),
      body: const Center(
        child: Text('EMI Calculator - Coming Soon'),
      ),
    );
  }
}