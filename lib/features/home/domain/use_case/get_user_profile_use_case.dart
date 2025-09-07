import 'package:dartz/dartz.dart';

import '/core/base_classes/base_one_response.dart';
import '/core/error/failures.dart';
import '/core/usecases/usecase.dart';
import '/features/home/domain/repo/home_repo.dart';

class GetVendorInfoUseCase extends UseCase<BaseOneResponse, NoParams> {
  final HomeRepo homeRepo;
  GetVendorInfoUseCase(this.homeRepo);
  @override
  Future<Either<Failure, BaseOneResponse>> call(NoParams params) async {
    return await homeRepo.getVendorInfo();
  }
}
