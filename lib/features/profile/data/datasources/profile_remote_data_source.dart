import 'package:dio/dio.dart';

import '/core/error/exceptions.dart';
import '/core/params/auth_params.dart';
import '/core/params/change_password_params.dart';
import '/core/params/friend_request_params.dart';
import '/features/profile/data/models/change_password_resp_model.dart';
import '/features/profile/data/models/edit_user_resp_model.dart';
import '/features/profile/data/models/respond_to_friend_request_model.dart';
import '/injection_container.dart';

abstract class ProfileRemoteDataSource {
  Future<ChangePasswordRespModel> changePassword(ChangePasswordParams params);
  Future<RespondToFriendRequestModel> respondToFriendRequest(
    FriendRequestParams params,
  );
  Future<EditUserRespModel> editRemoteUser(AuthParams params);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  @override
  Future<EditUserRespModel> editRemoteUser(AuthParams params) async {
    try {
      var formData = FormData();
      formData.fields.add(MapEntry('name', params.name.toString()));

      if (params.image != null) {
        formData.files.add(
          MapEntry(
            "image",
            await MultipartFile.fromFile(
              params.image!.path,
              filename: params.image!.path.split('/').last,
            ),
          ),
        );
      }

      final response = await dioConsumer.post('/profile', formData: formData);
      if (response['success'] == true) {
        return EditUserRespModel.fromJson(response);
      }
      throw ServerException(message: response['message'] ?? '');
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<RespondToFriendRequestModel> respondToFriendRequest(
    FriendRequestParams params,
  ) async {
    String url = '/friends/respond';
    try {
      final response = await dioConsumer.post(
        url,
        body: {'request_id': params.requestId, 'status': params.status},
      );
      if (response['status'] == 'success') {
        return RespondToFriendRequestModel.fromJson(response);
      }
      throw ServerException(message: response['message'] ?? '');
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ChangePasswordRespModel> changePassword(
    ChangePasswordParams params,
  ) async {
    final String url = '/change-password';
    try {
      final response = await dioConsumer.post(
        url,
        body: params.toJson(),
        //formData: true,
      );
      if (response['status'] == 'success') {
        return ChangePasswordRespModel.fromJson(response);
      }
      throw ServerException(message: response['message'] ?? '');
    } catch (e) {
      rethrow;
    }
  }
}
