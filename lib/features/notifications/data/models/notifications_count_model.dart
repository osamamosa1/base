import '/core/base_classes/base_one_response.dart';

class NotificationCountModel extends BaseOneResponse {
  const NotificationCountModel({
    super.status,
    super.data,
    super.message,
  });

  factory NotificationCountModel.fromJson(Map<String, dynamic> json) =>
      NotificationCountModel(
        status: json["status"],
        data: json["data"]?.toString(),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": data,
        "message": message,
      };
}
