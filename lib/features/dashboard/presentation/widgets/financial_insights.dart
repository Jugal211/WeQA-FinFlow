import 'package:flutter/material.dart';
import '../../../../core/utils/color_utils.dart';

class FinancialInsights extends StatelessWidget {
  const FinancialInsights({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'AI Financial Insights',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        
        // Insights Cards
        _buildInsightCard(
          context,
          title: 'Spending Pattern Alert',
          message: 'You\'ve spent 20% more on dining out this month compared to last month. Consider cooking at home more often.',
          icon: Icons.restaurant,
          color: const Color(0xFFFF9800),
          type: InsightType.warning,
        ),
        
        const SizedBox(height: 12),
        
        _buildInsightCard(
          context,
          title: 'Investment Opportunity',
          message: 'Based on your savings pattern, you can increase your SIP by ₹2,000 to reach your retirement goal faster.',
          icon: Icons.trending_up,
          color: const Color(0xFF4CAF50),
          type: InsightType.suggestion,
        ),
        
        const SizedBox(height: 12),
        
        _buildInsightCard(
          context,
          title: 'Budget Achievement',
          message: 'Great job! You\'re 15% under budget for transportation this month. Keep it up!',
          icon: Icons.emoji_events,
          color: const Color(0xFF2196F3),
          type: InsightType.achievement,
        ),
        
        const SizedBox(height: 12),
        
        _buildInsightCard(
          context,
          title: 'Goal Progress',
          message: 'You\'re on track to complete your vacation goal 2 months early. Consider setting a new goal!',
          icon: Icons.flag,
          color: const Color(0xFF9C27B0),
          type: InsightType.info,
        ),
      ],
    );
  }

  Widget _buildInsightCard(
    BuildContext context, {
    required String title,
    required String message,
    required IconData icon,
    required Color color,
    required InsightType type,
  }) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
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
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      _buildInsightBadge(context, type),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    message,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[600],
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInsightBadge(BuildContext context, InsightType type) {
    String text;
    Color backgroundColor;
    Color textColor;

    switch (type) {
      case InsightType.warning:
        text = 'Alert';
        backgroundColor = const Color(0xFFFF9800);
        textColor = Colors.white;
        break;
      case InsightType.suggestion:
        text = 'Tip';
        backgroundColor = const Color(0xFF4CAF50);
        textColor = Colors.white;
        break;
      case InsightType.achievement:
        text = 'Achievement';
        backgroundColor = const Color(0xFF2196F3);
        textColor = Colors.white;
        break;
      case InsightType.info:
        text = 'Info';
        backgroundColor = const Color(0xFF9C27B0);
        textColor = Colors.white;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }
}

enum InsightType {
  warning,
  suggestion,
  achievement,
  info,
}