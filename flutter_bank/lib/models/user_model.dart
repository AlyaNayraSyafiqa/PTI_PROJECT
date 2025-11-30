enum UserType { user, community }

class UserModel {
  final String id;
  final String name;
  final String email;
  final UserType userType;
  final double balance;
  final bool isWalletActivated;
  final int totalPoints;
  final double totalTrashWeight;
  final String? photoUrl;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.userType,
    this.balance = 0.0,
    this.isWalletActivated = false,
    this.totalPoints = 0,
    this.totalTrashWeight = 0.0,
    this.photoUrl,
  });

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    UserType? userType,
    double? balance,
    bool? isWalletActivated,
    int? totalPoints,
    double? totalTrashWeight,
    String? photoUrl,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      userType: userType ?? this.userType,
      balance: balance ?? this.balance,
      isWalletActivated: isWalletActivated ?? this.isWalletActivated,
      totalPoints: totalPoints ?? this.totalPoints,
      totalTrashWeight: totalTrashWeight ?? this.totalTrashWeight,
      photoUrl: photoUrl ?? this.photoUrl,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'userType': userType.toString(),
      'balance': balance,
      'isWalletActivated': isWalletActivated,
      'totalPoints': totalPoints,
      'totalTrashWeight': totalTrashWeight,
      'photoUrl': photoUrl,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      userType: json['userType'].toString().contains('community')
          ? UserType.community
          : UserType.user,
      balance: json['balance']?.toDouble() ?? 0.0,
      isWalletActivated: json['isWalletActivated'] ?? false,
      totalPoints: json['totalPoints'] ?? 0,
      totalTrashWeight: json['totalTrashWeight']?.toDouble() ?? 0.0,
      photoUrl: json['photoUrl'],
    );
  }
}

