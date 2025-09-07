import 'package:equatable/equatable.dart';

import '/core/base_classes/base_list_response.dart';

sealed class RespondToFriendRequestState extends Equatable {
  const RespondToFriendRequestState();

  @override
  List<Object> get props => [];
}

final class RespondToFriendRequestInitial extends RespondToFriendRequestState {}

final class RespondToFriendRequestLoading extends RespondToFriendRequestState {
  final bool isLoading;

  const RespondToFriendRequestLoading({required this.isLoading});
}

final class RespondToFriendRequestSuccess extends RespondToFriendRequestState {
  final BaseListResponse response;

  const RespondToFriendRequestSuccess({required this.response});
}

final class RespondToFriendRequestError extends RespondToFriendRequestState {
  final String message;

  const RespondToFriendRequestError({required this.message});
}
