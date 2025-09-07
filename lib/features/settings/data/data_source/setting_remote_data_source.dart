import '/core/error/exceptions.dart';
import '/core/params/change_password_params.dart';
import '/core/params/contact_us_param.dart';
import '/features/settings/data/model/change_password_resp_model.dart';
import '/features/settings/data/model/contact_us_resp_model.dart';
import '/features/settings/data/model/support_phone_resp_model.dart';
import '/injection_container.dart';

abstract class SettingRemoteDataSource {
  Future<SettingChangePasswordRespModel> settingChangePassword(
    ChangePasswordParams params,
  );
  Future<SupportPhoneRespModel> getRemoteSupportPhone();
  Future<ContactUsRespModel> contactUsMethod(ContactUsParam params);
}

class SettingRemoteDataSourceImpl extends SettingRemoteDataSource {
  @override
  Future<SettingChangePasswordRespModel> settingChangePassword(
    ChangePasswordParams params,
  ) async {
    String path = '/change-password';
    try {
      final response = await dioConsumer.post(path, body: params.toJson());
      return SettingChangePasswordRespModel.fromJson(response);
    } on ServerException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<ContactUsRespModel> contactUsMethod(ContactUsParam params) async {
    String path = '/contact';
    try {
      final response = await dioConsumer.post(path, body: params.toJson());
      if (response['status'] == 'Success') {
        return ContactUsRespModel.fromJson(response);
      } else {
        throw ServerException(message: response['message'] ?? 'Unknown error');
      }
    } on ServerException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<SupportPhoneRespModel> getRemoteSupportPhone() async {
    try {
      String url = '/get_setting_by_key?key=phone';

      final response = await dioConsumer.get(url);
      if (response != null && response != []) {
        return getSupportPhoneFromJson(response);
      }

      throw ServerException(message: response);
    } on ServerException {
      rethrow;
    } catch (error) {
      rethrow;
    }
  }
}
