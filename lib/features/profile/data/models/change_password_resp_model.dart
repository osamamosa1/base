import '/core/base_classes/base_list_response.dart';

class ChangePasswordRespModel extends BaseListResponse {
  const ChangePasswordRespModel({
    super.status,
    super.data,
    super.success,
    super.message,
  });
  factory ChangePasswordRespModel.fromJson(Map<String, dynamic> json) {
    return ChangePasswordRespModel(
      status: json['status'],
      data:
          json["result"] == null
              ? []
              : List<dynamic>.from(json["result"]!.map((x) => x)),
      success: json['success'],
      message: json['message'],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'result': data == null ? [] : List<dynamic>.from(data!.map((x) => x)),
      'success': success,
      'message': message,
    };
  }
}
