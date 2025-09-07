import 'package:dartz/dartz.dart';

import '/core/base_classes/base_list_response.dart';
import '/core/base_classes/base_one_response.dart';
import '/core/error/exceptions.dart';
import '/core/error/failures.dart';
import '/core/params/auth_params.dart';
import '/core/params/change_password_params.dart';
import '/core/params/friend_request_params.dart';
import '/core/utils/log_utils.dart';
import '/features/profile/data/datasources/profile_remote_data_source.dart';
import '/features/profile/domain/repositories/profile_repo.dart';

class ProfileRepoImpl implements ProfileRepo {
  final ProfileRemoteDataSource remote;
  ProfileRepoImpl({required this.remote});

  @override
  Future<Either<Failure, BaseOneResponse>> editUser(AuthParams params) async {
    try {
      final BaseOneResponse response = await remote.editRemoteUser(params);
      return Right(response);
    } on AppException catch (error) {
      Log.e(
        '[getUser] [${error.runtimeType.toString()}] ---- ${error.message}',
      );
      return Left(error.toFailure());
    }
  }

  @override
  Future<Either<Failure, BaseOneResponse>> getUser() {
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, BaseListResponse>> respondToFriendRequest(
    FriendRequestParams params,
  ) async {
    try {
      final BaseListResponse response = await remote.respondToFriendRequest(
        params,
      );
      return Right(response);
    } on AppException catch (error) {
      Log.e(
        '[respondToFriendRequest] [${error.runtimeType.toString()}] ---- ${error.message}',
      );
      return Left(error.toFailure());
    }
  }

  @override
  Future<Either<Failure, BaseListResponse>> changePassword(
    ChangePasswordParams params,
  ) async {
    try {
      final BaseListResponse response = await remote.changePassword(params);
      return Right(response);
    } on AppException catch (error) {
      Log.e(
        '[respondToFriendRequest] [${error.runtimeType.toString()}] ---- ${error.message}',
      );
      return Left(error.toFailure());
    }
  }
}
