import 'package:dartz/dartz.dart';

import '/core/base_classes/base_list_response.dart';
import '/core/base_classes/base_one_response.dart';
import '/core/error/failures.dart';
import '/core/params/auth_params.dart';
import '/core/params/change_password_params.dart';
import '/core/params/friend_request_params.dart';

abstract class ProfileRepo {
  Future<Either<Failure, BaseListResponse>> changePassword(
    ChangePasswordParams params,
  );
  Future<Either<Failure, BaseListResponse>> respondToFriendRequest(
    FriendRequestParams params,
  );
  Future<Either<Failure, BaseOneResponse>> getUser();
  Future<Either<Failure, BaseOneResponse>> editUser(AuthParams params);
}
