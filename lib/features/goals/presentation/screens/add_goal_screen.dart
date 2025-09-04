import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddGoalScreen extends ConsumerWidget {
  const AddGoalScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Goal'),
        actions: [
          TextButton(
            onPressed: () {
              // Save goal
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
      body: const Center(
        child: Text('Add Goal Form - Coming Soon'),
      ),
    );
  }
}