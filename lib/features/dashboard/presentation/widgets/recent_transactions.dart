import 'package:flutter/material.dart';
import '../../../../core/utils/color_utils.dart';
import 'package:intl/intl.dart';

class RecentTransactions extends StatelessWidget {
  const RecentTransactions({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Recent Transactions',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const Spacer(),
            TextButton(
              onPressed: () {
                // Navigate to all transactions
              },
              child: const Text('View All'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        
        Card(
          elevation: 2,
          child: Column(
            children: [
              _buildTransactionItem(
                context,
                title: 'Grocery Shopping',
                category: 'Food & Dining',
                amount: -2500.0,
                date: DateTime.now().subtract(const Duration(hours: 2)),
                icon: Icons.shopping_cart,
                color: const Color(0xFF4CAF50),
              ),
              const Divider(height: 1),
              _buildTransactionItem(
                context,
                title: 'Salary Credit',
                category: 'Income',
                amount: 75000.0,
                date: DateTime.now().subtract(const Duration(days: 1)),
                icon: Icons.account_balance,
                color: const Color(0xFF2196F3),
              ),
              const Divider(height: 1),
              _buildTransactionItem(
                context,
                title: 'Uber Ride',
                category: 'Transportation',
                amount: -350.0,
                date: DateTime.now().subtract(const Duration(days: 1)),
                icon: Icons.directions_car,
                color: const Color(0xFFFF9800),
              ),
              const Divider(height: 1),
              _buildTransactionItem(
                context,
                title: 'Netflix Subscription',
                category: 'Entertainment',
                amount: -799.0,
                date: DateTime.now().subtract(const Duration(days: 2)),
                icon: Icons.movie,
                color: const Color(0xFF9C27B0),
              ),
              const Divider(height: 1),
              _buildTransactionItem(
                context,
                title: 'SIP Investment',
                category: 'Investments',
                amount: -10000.0,
                date: DateTime.now().subtract(const Duration(days: 3)),
                icon: Icons.trending_up,
                color: const Color(0xFF00BCD4),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTransactionItem(
    BuildContext context, {
    required String title,
    required String category,
    required double amount,
    required DateTime date,
    required IconData icon,
    required Color color,
  }) {
    final isIncome = amount > 0;
    final formattedAmount = '${isIncome ? '+' : ''}₹${amount.abs().toStringAsFixed(0)}';
    final formattedDate = DateFormat('MMM dd, HH:mm').format(date);

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: ColorUtils.withOpacity(color, 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          color: color,
          size: 24,
        ),
      ),
      title: Text(
        title,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            category,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.grey[600],
            ),
          ),
          Text(
            formattedDate,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
      trailing: Text(
        formattedAmount,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.bold,
          color: isIncome ? const Color(0xFF4CAF50) : const Color(0xFFE53935),
        ),
      ),
      onTap: () {
        // Navigate to transaction details
      },
    );
  }
}