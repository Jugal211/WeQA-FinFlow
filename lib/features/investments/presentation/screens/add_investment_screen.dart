import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddInvestmentScreen extends ConsumerWidget {
  const AddInvestmentScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Investment'),
        actions: [
          TextButton(
            onPressed: () {
              // Save investment
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
      body: const Center(
        child: Text('Add Investment Form - Coming Soon'),
      ),
    );
  }
}