import '../../domain/entities/read_all_notifications_response.dart';

class ReadAllNotificationsModel extends ReadAllNotificationsResponse {
  const ReadAllNotificationsModel({
    required super.status,
    required super.message,
  });

  factory ReadAllNotificationsModel.fromJson(Map<String, dynamic> json) =>
      ReadAllNotificationsModel(
        status: json['status'],
        message: json['message'],
      );
}
