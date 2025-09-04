import 'package:cloud_firestore/cloud_firestore.dart';

class InvestmentModel {
  final String id;
  final String userId;
  final String name;
  final String type; // Mutual Funds, Stocks, SIP, etc.
  final double investedAmount;
  final double currentValue;
  final DateTime purchaseDate;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? symbol; // Stock symbol or fund code
  final int? quantity;
  final double? purchasePrice;
  final double? currentPrice;
  final bool isActive;
  final String? notes;
  final List<InvestmentTransaction> transactions;
  final Map<String, dynamic> metadata;

  InvestmentModel({
    required this.id,
    required this.userId,
    required this.name,
    required this.type,
    required this.investedAmount,
    required this.currentValue,
    required this.purchaseDate,
    required this.createdAt,
    required this.updatedAt,
    this.symbol,
    this.quantity,
    this.purchasePrice,
    this.currentPrice,
    this.isActive = true,
    this.notes,
    this.transactions = const [],
    this.metadata = const {},
  });

  factory InvestmentModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return InvestmentModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      name: data['name'] ?? '',
      type: data['type'] ?? '',
      investedAmount: (data['investedAmount'] ?? 0).toDouble(),
      currentValue: (data['currentValue'] ?? 0).toDouble(),
      purchaseDate: (data['purchaseDate'] as Timestamp).toDate(),
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
      symbol: data['symbol'],
      quantity: data['quantity'],
      purchasePrice: data['purchasePrice']?.toDouble(),
      currentPrice: data['currentPrice']?.toDouble(),
      isActive: data['isActive'] ?? true,
      notes: data['notes'],
      transactions: (data['transactions'] as List<dynamic>?)
              ?.map((e) => InvestmentTransaction.fromMap(e))
              .toList() ??
          [],
      metadata: data['metadata'] ?? {},
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'name': name,
      'type': type,
      'investedAmount': investedAmount,
      'currentValue': currentValue,
      'purchaseDate': Timestamp.fromDate(purchaseDate),
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'symbol': symbol,
      'quantity': quantity,
      'purchasePrice': purchasePrice,
      'currentPrice': currentPrice,
      'isActive': isActive,
      'notes': notes,
      'transactions': transactions.map((e) => e.toMap()).toList(),
      'metadata': metadata,
    };
  }

  // Calculate absolute returns
  double get absoluteReturns => currentValue - investedAmount;

  // Calculate percentage returns
  double get percentageReturns =>
      investedAmount > 0 ? (absoluteReturns / investedAmount) * 100 : 0;

  // Check if investment is profitable
  bool get isProfitable => absoluteReturns > 0;

  // Calculate days held
  int get daysHeld => DateTime.now().difference(purchaseDate).inDays;

  // Calculate annualized returns
  double get annualizedReturns {
    if (daysHeld <= 0 || investedAmount <= 0) return 0;
    final years = daysHeld / 365.25;
    return years > 0 ? (percentageReturns / years) : percentageReturns;
  }

  InvestmentModel copyWith({
    String? id,
    String? userId,
    String? name,
    String? type,
    double? investedAmount,
    double? currentValue,
    DateTime? purchaseDate,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? symbol,
    int? quantity,
    double? purchasePrice,
    double? currentPrice,
    bool? isActive,
    String? notes,
    List<InvestmentTransaction>? transactions,
    Map<String, dynamic>? metadata,
  }) {
    return InvestmentModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      type: type ?? this.type,
      investedAmount: investedAmount ?? this.investedAmount,
      currentValue: currentValue ?? this.currentValue,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      symbol: symbol ?? this.symbol,
      quantity: quantity ?? this.quantity,
      purchasePrice: purchasePrice ?? this.purchasePrice,
      currentPrice: currentPrice ?? this.currentPrice,
      isActive: isActive ?? this.isActive,
      notes: notes ?? this.notes,
      transactions: transactions ?? this.transactions,
      metadata: metadata ?? this.metadata,
    );
  }

  @override
  String toString() {
    return 'InvestmentModel(id: $id, name: $name, type: $type, returns: ${percentageReturns.toStringAsFixed(2)}%)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is InvestmentModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

class InvestmentTransaction {
  final String type; // Buy, Sell, Dividend
  final double amount;
  final int? quantity;
  final double? price;
  final DateTime date;
  final String? notes;

  InvestmentTransaction({
    required this.type,
    required this.amount,
    this.quantity,
    this.price,
    required this.date,
    this.notes,
  });

  factory InvestmentTransaction.fromMap(Map<String, dynamic> map) {
    return InvestmentTransaction(
      type: map['type'] ?? '',
      amount: (map['amount'] ?? 0).toDouble(),
      quantity: map['quantity'],
      price: map['price']?.toDouble(),
      date: (map['date'] as Timestamp).toDate(),
      notes: map['notes'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'type': type,
      'amount': amount,
      'quantity': quantity,
      'price': price,
      'date': Timestamp.fromDate(date),
      'notes': notes,
    };
  }
}