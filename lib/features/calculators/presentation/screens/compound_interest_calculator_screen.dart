import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CompoundInterestCalculatorScreen extends ConsumerWidget {
  const CompoundInterestCalculatorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Compound Interest Calculator'),
      ),
      body: const Center(
        child: Text('Compound Interest Calculator - Coming Soon'),
      ),
    );
  }
}