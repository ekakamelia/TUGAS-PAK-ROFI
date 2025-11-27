import 'sale_item.dart';

class Sale {
  int? id;
  DateTime date;
  double totalAmount;
  String paymentMethod; // 'cash', 'card', etc.
  List<SaleItem> items;

  Sale({
    this.id,
    required this.date,
    required this.totalAmount,
    required this.paymentMethod,
    required this.items,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'totalAmount': totalAmount,
      'paymentMethod': paymentMethod,
    };
  }

  factory Sale.fromMap(Map<String, dynamic> map, List<SaleItem> items) {
    return Sale(
      id: map['id'],
      date: DateTime.parse(map['date']),
      totalAmount: map['totalAmount'],
      paymentMethod: map['paymentMethod'],
      items: items,
    );
  }

  Sale copyWith({
    int? id,
    DateTime? date,
    double? totalAmount,
    String? paymentMethod,
    List<SaleItem>? items,
  }) {
    return Sale(
      id: id ?? this.id,
      date: date ?? this.date,
      totalAmount: totalAmount ?? this.totalAmount,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      items: items ?? this.items,
    );
  }
}
