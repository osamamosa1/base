import 'package:equatable/equatable.dart';

class ReadNotificationResponse extends Equatable {
  final String status;
  final String message;

  const ReadNotificationResponse({
    required this.status,
    required this.message,
  });

  @override
  List<Object?> get props => <Object?>[
        status,
        message,
      ];
}
