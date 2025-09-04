import 'package:cloud_firestore/cloud_firestore.dart';

class GoalModel {
  final String id;
  final String userId;
  final String name;
  final String description;
  final String category;
  final double targetAmount;
  final double currentAmount;
  final DateTime targetDate;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isCompleted;
  final String priority; // High, Medium, Low
  final String? imageUrl;
  final List<GoalContribution> contributions;
  final Map<String, dynamic> metadata;

  GoalModel({
    required this.id,
    required this.userId,
    required this.name,
    required this.description,
    required this.category,
    required this.targetAmount,
    this.currentAmount = 0.0,
    required this.targetDate,
    required this.createdAt,
    required this.updatedAt,
    this.isCompleted = false,
    this.priority = 'Medium',
    this.imageUrl,
    this.contributions = const [],
    this.metadata = const {},
  });

  factory GoalModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return GoalModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      category: data['category'] ?? '',
      targetAmount: (data['targetAmount'] ?? 0).toDouble(),
      currentAmount: (data['currentAmount'] ?? 0).toDouble(),
      targetDate: (data['targetDate'] as Timestamp).toDate(),
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
      isCompleted: data['isCompleted'] ?? false,
      priority: data['priority'] ?? 'Medium',
      imageUrl: data['imageUrl'],
      contributions: (data['contributions'] as List<dynamic>?)
              ?.map((e) => GoalContribution.fromMap(e))
              .toList() ??
          [],
      metadata: data['metadata'] ?? {},
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'name': name,
      'description': description,
      'category': category,
      'targetAmount': targetAmount,
      'currentAmount': currentAmount,
      'targetDate': Timestamp.fromDate(targetDate),
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'isCompleted': isCompleted,
      'priority': priority,
      'imageUrl': imageUrl,
      'contributions': contributions.map((e) => e.toMap()).toList(),
      'metadata': metadata,
    };
  }

  // Calculate progress percentage
  double get progressPercentage =>
      targetAmount > 0 ? (currentAmount / targetAmount) * 100 : 0;

  // Calculate remaining amount
  double get remainingAmount => targetAmount - currentAmount;

  // Calculate days remaining
  int get daysRemaining => targetDate.difference(DateTime.now()).inDays;

  // Check if goal is overdue
  bool get isOverdue => DateTime.now().isAfter(targetDate) && !isCompleted;

  // Calculate required monthly savings
  double get requiredMonthlySavings {
    if (isCompleted || daysRemaining <= 0) return 0;
    final monthsRemaining = daysRemaining / 30.44; // Average days per month
    return monthsRemaining > 0 ? remainingAmount / monthsRemaining : remainingAmount;
  }

  // Get goal status
  GoalStatus get status {
    if (isCompleted) return GoalStatus.completed;
    if (isOverdue) return GoalStatus.overdue;
    if (progressPercentage >= 75) return GoalStatus.onTrack;
    if (progressPercentage >= 50) return GoalStatus.behindSchedule;
    return GoalStatus.needsAttention;
  }

  GoalModel copyWith({
    String? id,
    String? userId,
    String? name,
    String? description,
    String? category,
    double? targetAmount,
    double? currentAmount,
    DateTime? targetDate,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isCompleted,
    String? priority,
    String? imageUrl,
    List<GoalContribution>? contributions,
    Map<String, dynamic>? metadata,
  }) {
    return GoalModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      description: description ?? this.description,
      category: category ?? this.category,
      targetAmount: targetAmount ?? this.targetAmount,
      currentAmount: currentAmount ?? this.currentAmount,
      targetDate: targetDate ?? this.targetDate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isCompleted: isCompleted ?? this.isCompleted,
      priority: priority ?? this.priority,
      imageUrl: imageUrl ?? this.imageUrl,
      contributions: contributions ?? this.contributions,
      metadata: metadata ?? this.metadata,
    );
  }

  @override
  String toString() {
    return 'GoalModel(id: $id, name: $name, target: $targetAmount, current: $currentAmount)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is GoalModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

class GoalContribution {
  final double amount;
  final DateTime date;
  final String? notes;

  GoalContribution({
    required this.amount,
    required this.date,
    this.notes,
  });

  factory GoalContribution.fromMap(Map<String, dynamic> map) {
    return GoalContribution(
      amount: (map['amount'] ?? 0).toDouble(),
      date: (map['date'] as Timestamp).toDate(),
      notes: map['notes'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'amount': amount,
      'date': Timestamp.fromDate(date),
      'notes': notes,
    };
  }
}

enum GoalStatus {
  completed,
  onTrack,
  behindSchedule,
  needsAttention,
  overdue,
}