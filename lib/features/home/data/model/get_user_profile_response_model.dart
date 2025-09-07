import '/core/base_classes/base_one_response.dart';
import '/features/home/domain/entity/user_profile_entity.dart';

class GetVendorInfoResponseModel extends BaseOneResponse {
  const GetVendorInfoResponseModel({super.data});
  factory GetVendorInfoResponseModel.fromJson(Map<String, dynamic> json) {
    return GetVendorInfoResponseModel(data: MyProfile.fromJson(json['vendor']));
  }
}

class MyProfile extends MyProfileEntity {
  const MyProfile({
    super.id,
    super.name,
    super.businessName,
    super.city,
    super.address,
    super.email,
    super.phone,
  });
  factory MyProfile.fromJson(Map<String, dynamic> json) {
    return MyProfile(
      id: json['id'],
      businessName: json['business_name'],
      city: json['city'],
      address: json['address'],
      name: json['full_name'],
      email: json['email'],
      phone: json['phone'],
    );
  }
}
