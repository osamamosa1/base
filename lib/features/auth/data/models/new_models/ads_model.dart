import '/features/auth/domain/entities/ads_entity.dart';

List<AdModel> adsRespModelFromJson(dynamic str) =>
    List<AdModel>.from(str.map((x) => AdModel.fromJson(x)));

class AdModel extends AdEntity {
  const AdModel({super.photo, super.link, super.active});

  factory AdModel.fromJson(Map<String, dynamic> json) {
    return AdModel(
      photo: json['photo'] ?? '',
      link: json['link'] ?? '',
      active: json['active'] ?? '0',
    );
  }

  Map<String, dynamic> toJson() {
    return {'photo': photo, 'link': link, 'active': active};
  }
}
