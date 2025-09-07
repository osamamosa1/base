import '/core/base_classes/base_list_response.dart';

class RespondToFriendRequestModel extends BaseListResponse {
  const RespondToFriendRequestModel({
    super.status,
    super.data,
    super.success,
    super.message,
  });
  factory RespondToFriendRequestModel.fromJson(Map<String, dynamic> json) {
    return RespondToFriendRequestModel(
      status: json['status'],
      data: json['data'] as List<dynamic>?,
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'data': data,
      'success': success,
      'message': message,
    };
  }
}
