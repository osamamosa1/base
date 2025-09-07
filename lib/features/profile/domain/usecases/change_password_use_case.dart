// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';

import '/core/base_classes/base_list_response.dart';
import '/core/error/failures.dart';
import '/core/params/change_password_params.dart';
import '/core/usecases/usecase.dart';
import '/features/profile/domain/repositories/profile_repo.dart';

class ChangePasswordUseCase
    extends UseCase<BaseListResponse, ChangePasswordParams> {
  final ProfileRepo profileRepository;
  ChangePasswordUseCase({required this.profileRepository});
  @override
  Future<Either<Failure, BaseListResponse>> call(
    ChangePasswordParams params,
  ) async {
    return await profileRepository.changePassword(params);
  }
}
