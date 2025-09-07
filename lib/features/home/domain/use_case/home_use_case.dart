// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';

import '/core/error/failures.dart';
import '/core/usecases/usecase.dart';
import '/features/home/domain/entity/terms_sales_returns.dart';
import '/features/home/domain/repo/home_repo.dart';

class GetHomeUseCase extends UseCase<TermsSalesReturnsEntity, NoParams> {
  final HomeRepo homeRepo;
  GetHomeUseCase({required this.homeRepo});
  @override
  Future<Either<Failure, TermsSalesReturnsEntity>> call(params) async {
    return await homeRepo.getTermsSalesReturns();
  }
}
