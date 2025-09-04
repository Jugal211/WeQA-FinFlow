import 'package:cloud_firestore/cloud_firestore.dart';

class ExpenseModel {
  final String id;
  final String userId;
  final double amount;
  final String category;
  final String description;
  final DateTime date;
  final List<String> tags;
  final String? notes;
  final String? receiptUrl;
  final String? receiptPath;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String paymentMethod;
  final bool isRecurring;
  final String? recurringFrequency;
  final DateTime? recurringEndDate;

  ExpenseModel({
    required this.id,
    required this.userId,
    required this.amount,
    required this.category,
    required this.description,
    required this.date,
    this.tags = const [],
    this.notes,
    this.receiptUrl,
    this.receiptPath,
    required this.createdAt,
    required this.updatedAt,
    this.paymentMethod = 'Cash',
    this.isRecurring = false,
    this.recurringFrequency,
    this.recurringEndDate,
  });

  factory ExpenseModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ExpenseModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      amount: (data['amount'] ?? 0).toDouble(),
      category: data['category'] ?? '',
      description: data['description'] ?? '',
      date: (data['date'] as Timestamp).toDate(),
      tags: List<String>.from(data['tags'] ?? []),
      notes: data['notes'],
      receiptUrl: data['receiptUrl'],
      receiptPath: data['receiptPath'],
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
      paymentMethod: data['paymentMethod'] ?? 'Cash',
      isRecurring: data['isRecurring'] ?? false,
      recurringFrequency: data['recurringFrequency'],
      recurringEndDate: data['recurringEndDate'] != null
          ? (data['recurringEndDate'] as Timestamp).toDate()
          : null,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'amount': amount,
      'category': category,
      'description': description,
      'date': Timestamp.fromDate(date),
      'tags': tags,
      'notes': notes,
      'receiptUrl': receiptUrl,
      'receiptPath': receiptPath,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'paymentMethod': paymentMethod,
      'isRecurring': isRecurring,
      'recurringFrequency': recurringFrequency,
      'recurringEndDate': recurringEndDate != null
          ? Timestamp.fromDate(recurringEndDate!)
          : null,
    };
  }

  ExpenseModel copyWith({
    String? id,
    String? userId,
    double? amount,
    String? category,
    String? description,
    DateTime? date,
    List<String>? tags,
    String? notes,
    String? receiptUrl,
    String? receiptPath,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? paymentMethod,
    bool? isRecurring,
    String? recurringFrequency,
    DateTime? recurringEndDate,
  }) {
    return ExpenseModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      description: description ?? this.description,
      date: date ?? this.date,
      tags: tags ?? this.tags,
      notes: notes ?? this.notes,
      receiptUrl: receiptUrl ?? this.receiptUrl,
      receiptPath: receiptPath ?? this.receiptPath,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      isRecurring: isRecurring ?? this.isRecurring,
      recurringFrequency: recurringFrequency ?? this.recurringFrequency,
      recurringEndDate: recurringEndDate ?? this.recurringEndDate,
    );
  }

  @override
  String toString() {
    return 'ExpenseModel(id: $id, amount: $amount, category: $category, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ExpenseModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}