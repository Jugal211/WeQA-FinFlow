import 'package:cloud_firestore/cloud_firestore.dart';

class BudgetModel {
  final String id;
  final String userId;
  final String category;
  final double allocatedAmount;
  final double spentAmount;
  final String period; // Weekly, Monthly, Quarterly, Yearly
  final DateTime startDate;
  final DateTime endDate;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isActive;
  final double alertThreshold; // Percentage (e.g., 80 for 80%)
  final String? notes;
  final List<String> excludedTags;

  BudgetModel({
    required this.id,
    required this.userId,
    required this.category,
    required this.allocatedAmount,
    this.spentAmount = 0.0,
    required this.period,
    required this.startDate,
    required this.endDate,
    required this.createdAt,
    required this.updatedAt,
    this.isActive = true,
    this.alertThreshold = 80.0,
    this.notes,
    this.excludedTags = const [],
  });

  factory BudgetModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return BudgetModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      category: data['category'] ?? '',
      allocatedAmount: (data['allocatedAmount'] ?? 0).toDouble(),
      spentAmount: (data['spentAmount'] ?? 0).toDouble(),
      period: data['period'] ?? 'Monthly',
      startDate: (data['startDate'] as Timestamp).toDate(),
      endDate: (data['endDate'] as Timestamp).toDate(),
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
      isActive: data['isActive'] ?? true,
      alertThreshold: (data['alertThreshold'] ?? 80.0).toDouble(),
      notes: data['notes'],
      excludedTags: List<String>.from(data['excludedTags'] ?? []),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'category': category,
      'allocatedAmount': allocatedAmount,
      'spentAmount': spentAmount,
      'period': period,
      'startDate': Timestamp.fromDate(startDate),
      'endDate': Timestamp.fromDate(endDate),
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'isActive': isActive,
      'alertThreshold': alertThreshold,
      'notes': notes,
      'excludedTags': excludedTags,
    };
  }

  // Calculate remaining amount
  double get remainingAmount => allocatedAmount - spentAmount;

  // Calculate spent percentage
  double get spentPercentage => 
      allocatedAmount > 0 ? (spentAmount / allocatedAmount) * 100 : 0;

  // Check if budget is exceeded
  bool get isExceeded => spentAmount > allocatedAmount;

  // Check if alert threshold is reached
  bool get isAlertThresholdReached => spentPercentage >= alertThreshold;

  // Get budget status
  BudgetStatus get status {
    if (isExceeded) return BudgetStatus.exceeded;
    if (isAlertThresholdReached) return BudgetStatus.warning;
    return BudgetStatus.onTrack;
  }

  // Check if budget is expired
  bool get isExpired => DateTime.now().isAfter(endDate);

  BudgetModel copyWith({
    String? id,
    String? userId,
    String? category,
    double? allocatedAmount,
    double? spentAmount,
    String? period,
    DateTime? startDate,
    DateTime? endDate,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
    double? alertThreshold,
    String? notes,
    List<String>? excludedTags,
  }) {
    return BudgetModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      category: category ?? this.category,
      allocatedAmount: allocatedAmount ?? this.allocatedAmount,
      spentAmount: spentAmount ?? this.spentAmount,
      period: period ?? this.period,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
      alertThreshold: alertThreshold ?? this.alertThreshold,
      notes: notes ?? this.notes,
      excludedTags: excludedTags ?? this.excludedTags,
    );
  }

  @override
  String toString() {
    return 'BudgetModel(id: $id, category: $category, allocated: $allocatedAmount, spent: $spentAmount)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BudgetModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

enum BudgetStatus {
  onTrack,
  warning,
  exceeded,
}