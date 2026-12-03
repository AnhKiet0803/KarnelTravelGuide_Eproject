class User {
  const User({
    required this.username,
    required this.email,
    required this.fullName,
    this.phone = '',
    this.address = '',
    this.role = 'User',
    this.deviceToken,
  });

  final String username;
  final String email;
  final String fullName;
  final String phone;
  final String address;
  final String role;
  final String? deviceToken;

  bool get isAdmin => role.toLowerCase() == 'admin';

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      username: (json['username'] ?? json['userName'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      fullName: (json['fullName'] ?? json['name'] ?? '').toString(),
      phone: (json['phone'] ?? json['phoneNumber'] ?? '').toString(),
      address: (json['address'] ?? '').toString(),
      role: (json['role'] ?? 'User').toString(),
      deviceToken: json['deviceToken']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'username': username,
        'email': email,
        'fullName': fullName,
        'phone': phone,
        'address': address,
        'role': role,
        if (deviceToken != null) 'deviceToken': deviceToken,
      };

  User copyWith({
    String? fullName,
    String? phone,
    String? address,
    String? deviceToken,
  }) {
    return User(
      username: username,
      email: email,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      role: role,
      deviceToken: deviceToken ?? this.deviceToken,
    );
  }
}
