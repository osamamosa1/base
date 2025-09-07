import 'package:bloc/bloc.dart';

import '/core/params/friend_request_params.dart';
import '/features/profile/domain/usecases/responsed_to_friend_request_use_case.dart';
import '/features/profile/presentation/cubit/respond_to_friend_request/respond_to_friend_request_state.dart';

class RespondToFriendRequestCubit extends Cubit<RespondToFriendRequestState> {
  ResponsedToFriendRequestUseCase responsedToFriendRequestUseCase;
  RespondToFriendRequestCubit(this.responsedToFriendRequestUseCase)
    : super(RespondToFriendRequestInitial());
  bool isLoading = false;
  Future<void> responsedToFriendRequest(FriendRequestParams parms) async {
    changeLoading();
    try {
      final result = await responsedToFriendRequestUseCase.call(parms);
      changeLoading();
      emit(
        result.fold(
          (failure) =>
              RespondToFriendRequestError(message: failure.message ?? ""),
          (resp) => RespondToFriendRequestSuccess(response: resp),
        ),
      );
    } catch (e) {
      emit(RespondToFriendRequestError(message: e.toString()));
    }
  }

  void changeLoading() {
    isLoading = !isLoading;
    emit(RespondToFriendRequestLoading(isLoading: isLoading));
  }
}
