import 'package:dartz/dartz.dart';

import '/core/base_classes/base_list_response.dart';
import '/core/error/failures.dart';
import '/core/params/friend_request_params.dart';
import '/core/usecases/usecase.dart';
import '/features/profile/domain/repositories/profile_repo.dart';

class ResponsedToFriendRequestUseCase
    extends UseCase<BaseListResponse, FriendRequestParams> {
  final ProfileRepo profileRepository;

  ResponsedToFriendRequestUseCase(this.profileRepository);

  @override
  Future<Either<Failure, BaseListResponse>> call(
    FriendRequestParams params,
  ) async {
    return await profileRepository.respondToFriendRequest(params);
  }
}
