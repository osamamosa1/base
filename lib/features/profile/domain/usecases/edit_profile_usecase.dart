import 'package:dartz/dartz.dart';

import '/core/base_classes/base_one_response.dart';
import '/core/params/auth_params.dart';
import '/features/profile/domain/repositories/profile_repo.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';

class EditProfileUseCase implements UseCase<BaseOneResponse, AuthParams> {
  final ProfileRepo profileRepo;

  EditProfileUseCase({required this.profileRepo});
  @override
  Future<Either<Failure, BaseOneResponse>> call(AuthParams params) =>
      profileRepo.editUser(params);
}
