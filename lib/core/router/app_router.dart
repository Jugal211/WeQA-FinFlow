import 'package:flutter/material.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/signup_screen.dart';
import '../../features/auth/presentation/screens/forgot_password_screen.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/expenses/presentation/screens/expenses_screen.dart';
import '../../features/expenses/presentation/screens/add_expense_screen.dart';
import '../../features/budgets/presentation/screens/budgets_screen.dart';
import '../../features/budgets/presentation/screens/add_budget_screen.dart';
import '../../features/goals/presentation/screens/goals_screen.dart';
import '../../features/goals/presentation/screens/add_goal_screen.dart';
import '../../features/investments/presentation/screens/investments_screen.dart';
import '../../features/investments/presentation/screens/add_investment_screen.dart';
import '../../features/calculators/presentation/screens/calculators_screen.dart';
import '../../features/calculators/presentation/screens/sip_calculator_screen.dart';
import '../../features/calculators/presentation/screens/emi_calculator_screen.dart';
import '../../features/calculators/presentation/screens/retirement_calculator_screen.dart';
import '../../features/calculators/presentation/screens/loan_calculator_screen.dart';
import '../../features/calculators/presentation/screens/compound_interest_calculator_screen.dart';
import '../../features/calculators/presentation/screens/inflation_calculator_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/profile/presentation/screens/settings_screen.dart';

class AppRouter {
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';
  static const String dashboard = '/dashboard';
  static const String expenses = '/expenses';
  static const String addExpense = '/add-expense';
  static const String budgets = '/budgets';
  static const String addBudget = '/add-budget';
  static const String goals = '/goals';
  static const String addGoal = '/add-goal';
  static const String investments = '/investments';
  static const String addInvestment = '/add-investment';
  static const String calculators = '/calculators';
  static const String sipCalculator = '/sip-calculator';
  static const String emiCalculator = '/emi-calculator';
  static const String retirementCalculator = '/retirement-calculator';
  static const String loanCalculator = '/loan-calculator';
  static const String compoundInterestCalculator = '/compound-interest-calculator';
  static const String inflationCalculator = '/inflation-calculator';
  static const String profile = '/profile';
  static const String settings = '/settings';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      
      case signup:
        return MaterialPageRoute(builder: (_) => const SignupScreen());
      
      case forgotPassword:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());
      
      case dashboard:
        return MaterialPageRoute(builder: (_) => const DashboardScreen());
      
      case expenses:
        return MaterialPageRoute(builder: (_) => const ExpensesScreen());
      
      case addExpense:
        return MaterialPageRoute(builder: (_) => const AddExpenseScreen());
      
      case budgets:
        return MaterialPageRoute(builder: (_) => const BudgetsScreen());
      
      case addBudget:
        return MaterialPageRoute(builder: (_) => const AddBudgetScreen());
      
      case goals:
        return MaterialPageRoute(builder: (_) => const GoalsScreen());
      
      case addGoal:
        return MaterialPageRoute(builder: (_) => const AddGoalScreen());
      
      case investments:
        return MaterialPageRoute(builder: (_) => const InvestmentsScreen());
      
      case addInvestment:
        return MaterialPageRoute(builder: (_) => const AddInvestmentScreen());
      
      case calculators:
        return MaterialPageRoute(builder: (_) => const CalculatorsScreen());
      
      case sipCalculator:
        return MaterialPageRoute(builder: (_) => const SipCalculatorScreen());
      
      case emiCalculator:
        return MaterialPageRoute(builder: (_) => const EmiCalculatorScreen());
      
      case retirementCalculator:
        return MaterialPageRoute(builder: (_) => const RetirementCalculatorScreen());
      
      case loanCalculator:
        return MaterialPageRoute(builder: (_) => const LoanCalculatorScreen());
      
      case compoundInterestCalculator:
        return MaterialPageRoute(builder: (_) => const CompoundInterestCalculatorScreen());
      
      case inflationCalculator:
        return MaterialPageRoute(builder: (_) => const InflationCalculatorScreen());
      
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      
      case AppRouter.settings:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
      
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }

  // Custom page transitions
  static Route<dynamic> fadeTransition(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }

  static Route<dynamic> slideTransition(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.ease;

        var tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: curve),
        );

        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}