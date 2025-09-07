import '../../domain/entities/read_notification_response.dart';

class ReadNotificationModel extends ReadNotificationResponse {
  const ReadNotificationModel({
    required super.status,
    required super.message,
  });

  factory ReadNotificationModel.fromJson(Map<String, dynamic> json) =>
      ReadNotificationModel(
        status: json['status'],
        message: json['message'],
      );
}
