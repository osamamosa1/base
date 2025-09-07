import '/core/base_classes/base_one_response.dart';

class ContactUsRespModel extends BaseOneResponse {
  const ContactUsRespModel({super.message, super.status});
  factory ContactUsRespModel.fromJson(Map<String, dynamic> json) {
    return ContactUsRespModel(status: json['status'], message: json['message']);
  }
}
