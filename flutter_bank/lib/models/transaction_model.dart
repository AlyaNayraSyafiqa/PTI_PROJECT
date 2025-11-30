import 'trash_item_model.dart';

enum TransactionType { sell, buy }
enum TransactionStatus { pending, completed, cancelled }

class TransactionModel {
  final String id;
  final String sellerId;
  final String sellerName;
  final String? buyerId;
  final String? buyerName;
  final List<TrashItemModel> items;
  final double totalAmount;
  final TransactionType type;
  final TransactionStatus status;
  final DateTime createdAt;
  final String qrCode;

  TransactionModel({
    required this.id,
    required this.sellerId,
    required this.sellerName,
    this.buyerId,
    this.buyerName,
    required this.items,
    required this.totalAmount,
    required this.type,
    required this.status,
    required this.createdAt,
    required this.qrCode,
  });

  double get totalWeight => items.fold(0.0, (sum, item) => sum + item.weight);
  int get totalPoints => (totalWeight * 10).toInt(); // 1kg = 10 points

  TransactionModel copyWith({
    String? id,
    String? sellerId,
    String? sellerName,
    String? buyerId,
    String? buyerName,
    List<TrashItemModel>? items,
    double? totalAmount,
    TransactionType? type,
    TransactionStatus? status,
    DateTime? createdAt,
    String? qrCode,
  }) {
    return TransactionModel(
      id: id ?? this.id,
      sellerId: sellerId ?? this.sellerId,
      sellerName: sellerName ?? this.sellerName,
      buyerId: buyerId ?? this.buyerId,
      buyerName: buyerName ?? this.buyerName,
      items: items ?? this.items,
      totalAmount: totalAmount ?? this.totalAmount,
      type: type ?? this.type,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      qrCode: qrCode ?? this.qrCode,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sellerId': sellerId,
      'sellerName': sellerName,
      'buyerId': buyerId,
      'buyerName': buyerName,
      'items': items.map((item) => item.toJson()).toList(),
      'totalAmount': totalAmount,
      'type': type.toString(),
      'status': status.toString(),
      'createdAt': createdAt.toIso8601String(),
      'qrCode': qrCode,
    };
  }

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'],
      sellerId: json['sellerId'],
      sellerName: json['sellerName'],
      buyerId: json['buyerId'],
      buyerName: json['buyerName'],
      items: (json['items'] as List)
          .map((item) => TrashItemModel.fromJson(item))
          .toList(),
      totalAmount: json['totalAmount']?.toDouble() ?? 0.0,
      type: json['type'].toString().contains('buy')
          ? TransactionType.buy
          : TransactionType.sell,
      status: json['status'].toString().contains('completed')
          ? TransactionStatus.completed
          : json['status'].toString().contains('cancelled')
              ? TransactionStatus.cancelled
              : TransactionStatus.pending,
      createdAt: DateTime.parse(json['createdAt']),
      qrCode: json['qrCode'],
    );
  }
}

