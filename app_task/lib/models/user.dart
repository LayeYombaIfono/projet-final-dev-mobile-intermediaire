class User {
  final int? id;
  final String username;
  final String? phone;
  final String password;
  final DateTime? createdAt;

  User({
    this.id,
    required this.username,
    this.phone,
    required this.password,
    this.createdAt,
  });

  // Convertir un Map en objet User
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      username: map['username'],
      phone: map['phone'],
      password: map['password'],
      createdAt: map['created_at'] != null 
          ? DateTime.parse(map['created_at'])
          : null,
    );
  }

  // Convertir un objet User en Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'phone': phone,
      'password': password,
      'created_at': createdAt?.toIso8601String(),
    };
  }

  // Copier l'objet avec des modifications
  User copyWith({
    int? id,
    String? username,
    String? phone,
    String? password,
    DateTime? createdAt,
  }) {
    return User(
      id: id ?? this.id,
      username: username ?? this.username,
      phone: phone ?? this.phone,
      password: password ?? this.password,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return 'User{id: $id, username: $username, phone: $phone, createdAt: $createdAt}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is User &&
        other.id == id &&
        other.username == username &&
        other.phone == phone &&
        other.password == password &&
        other.createdAt == createdAt;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        username.hashCode ^
        phone.hashCode ^
        password.hashCode ^
        createdAt.hashCode;
  }
}
