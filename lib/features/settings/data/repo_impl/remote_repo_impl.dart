import 'package:dartz/dartz.dart';

import '/core/base_classes/base_one_response.dart';
import '/core/error/exceptions.dart';
import '/core/error/failures.dart';
import '/core/params/change_password_params.dart';
import '/core/params/contact_us_param.dart';
import '/features/settings/data/data_source/setting_remote_data_source.dart';
import '/features/settings/data/model/support_phone_resp_model.dart';
import '/features/settings/domain/repo/setting_repo.dart';

class SettingRemoteRepoImpl extends SettingRepo {
  final SettingRemoteDataSource settingRemoteDataSource;
  SettingRemoteRepoImpl({required this.settingRemoteDataSource});
  @override
  Future<Either<Failure, BaseOneResponse>> settingChangePassword(
    ChangePasswordParams params,
  ) async {
    try {
      final response = await settingRemoteDataSource.settingChangePassword(
        params,
      );
      return Right(BaseOneResponse(message: response.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, BaseOneResponse>> contactUsMethod(
    ContactUsParam param,
  ) async {
    try {
      final response = await settingRemoteDataSource.contactUsMethod(param);
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, SupportPhoneRespModel>> getSupportPhone() async {
    try {
      final response = await settingRemoteDataSource.getRemoteSupportPhone();
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
