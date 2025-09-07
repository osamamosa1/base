class LoginRespModel {
  final String token;
  final VendorModel vendor;

  LoginRespModel({
    required this.token,
    required this.vendor,
  });

  factory LoginRespModel.fromJson(Map<String, dynamic> json) {
    return LoginRespModel(
      token: json['token'],
      vendor: VendorModel.fromJson(json['vendor']),
    );
  }

  Map<String, dynamic> toJson() => {
        'token': token,
        'vendor': vendor.toJson(),
      };
}

class VendorModel {
  final int id;
  final String fullName;
  final String email;
  final String phone;

  VendorModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
  });

  factory VendorModel.fromJson(Map<String, dynamic> json) {
    return VendorModel(
      id: json['id'],
      fullName: json['full_name'],
      email: json['email'],
      phone: json['phone'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'full_name': fullName,
        'email': email,
        'phone': phone,
      };
}
