import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SipCalculatorScreen extends ConsumerWidget {
  const SipCalculatorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SIP Calculator'),
      ),
      body: const Center(
        child: Text('SIP Calculator - Coming Soon'),
      ),
    );
  }
}