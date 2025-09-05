import 'package:flutter/material.dart';
import '../../../../core/utils/color_utils.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/router/app_router.dart';

class CalculatorsScreen extends ConsumerWidget {
  const CalculatorsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Financial Calculators')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _buildCalculatorCard(
              context,
              title: 'SIP Calculator',
              description: 'Calculate SIP returns',
              icon: Icons.trending_up,
              color: const Color(0xFF4CAF50),
              onTap: () =>
                  Navigator.pushNamed(context, AppRouter.sipCalculator),
            ),
            _buildCalculatorCard(
              context,
              title: 'EMI Calculator',
              description: 'Calculate loan EMI',
              icon: Icons.calculate,
              color: const Color(0xFF2196F3),
              onTap: () =>
                  Navigator.pushNamed(context, AppRouter.emiCalculator),
            ),
            _buildCalculatorCard(
              context,
              title: 'Retirement Planning',
              description: 'Plan for retirement',
              icon: Icons.elderly,
              color: const Color(0xFFFF9800),
              onTap: () =>
                  Navigator.pushNamed(context, AppRouter.retirementCalculator),
            ),
            _buildCalculatorCard(
              context,
              title: 'Loan Calculator',
              description: 'Calculate loan details',
              icon: Icons.account_balance,
              color: const Color(0xFF9C27B0),
              onTap: () =>
                  Navigator.pushNamed(context, AppRouter.loanCalculator),
            ),
            _buildCalculatorCard(
              context,
              title: 'Compound Interest',
              description: 'Calculate compound returns',
              icon: Icons.savings,
              color: const Color(0xFF00BCD4),
              onTap: () => Navigator.pushNamed(
                context,
                AppRouter.compoundInterestCalculator,
              ),
            ),
            _buildCalculatorCard(
              context,
              title: 'Inflation Impact',
              description: 'Calculate inflation effect',
              icon: Icons.show_chart,
              color: const Color(0xFFE53935),
              onTap: () =>
                  Navigator.pushNamed(context, AppRouter.inflationCalculator),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCalculatorCard(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: ColorUtils.withOpacity(color, 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 32),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                textAlign: TextAlign.center,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
