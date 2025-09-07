import 'package:dartz/dartz.dart';

import '/core/error/failures.dart';
import '/core/usecases/usecase.dart';
import '/features/auth/domain/entities/ads_entity.dart';
import '/features/auth/domain/repositories/auth_repo.dart';

class GetAdsUsecase extends UseCase<List<AdEntity>, NoParams> {
  final AuthRepository repository;

  GetAdsUsecase({required this.repository});

  @override
  Future<Either<Failure, List<AdEntity>>> call(NoParams params) async =>
      await repository.getads();
}
