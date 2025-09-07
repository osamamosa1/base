import 'package:equatable/equatable.dart';

class ReadAllNotificationsResponse extends Equatable {
  final String status;
  final String message;

  const ReadAllNotificationsResponse({
    required this.status,
    required this.message,
  });

  @override
  List<Object?> get props => <Object?>[
        status,
        message,
      ];
}
