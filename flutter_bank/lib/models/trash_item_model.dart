enum TrashType { organic, inorganic }

class TrashItemModel {
  final String id;
  final String name;
  final TrashType type;
  final double weight; // in kg
  final double pricePerKg;
  final String description;
  final DateTime createdAt;

  TrashItemModel({
    required this.id,
    required this.name,
    required this.type,
    required this.weight,
    required this.pricePerKg,
    required this.description,
    required this.createdAt,
  });

  double get totalPrice => weight * pricePerKg;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type.toString(),
      'weight': weight,
      'pricePerKg': pricePerKg,
      'description': description,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory TrashItemModel.fromJson(Map<String, dynamic> json) {
    return TrashItemModel(
      id: json['id'],
      name: json['name'],
      type: json['type'].toString().contains('organic')
          ? TrashType.organic
          : TrashType.inorganic,
      weight: json['weight']?.toDouble() ?? 0.0,
      pricePerKg: json['pricePerKg']?.toDouble() ?? 0.0,
      description: json['description'] ?? '',
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

