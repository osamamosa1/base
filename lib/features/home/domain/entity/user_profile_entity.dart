import 'package:equatable/equatable.dart';

/*
{
        "id": 1,
        "full_name": "تاجر 1",
        "email": "vendor1@gmail.com",
        "phone": "01015112457"
    }
}
 */

class MyProfileEntity extends Equatable {
  final int? id;
  final String? businessName;
  final String? name;
  final String? email;
  final String? city;
  final String? address;
  final String? phone;
  const MyProfileEntity({
    this.id,
    this.businessName,
    this.name,
    this.address,
    this.city,
    this.email,
    this.phone,
  });

  @override
  List<Object?> get props => [
        id,
        businessName,
        name,
        city,
        address,
        email,
        phone,
      ];
}
