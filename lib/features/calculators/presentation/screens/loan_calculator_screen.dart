import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoanCalculatorScreen extends ConsumerWidget {
  const LoanCalculatorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Loan Calculator'),
      ),
      body: const Center(
        child: Text('Loan Calculator - Coming Soon'),
      ),
    );
  }
}