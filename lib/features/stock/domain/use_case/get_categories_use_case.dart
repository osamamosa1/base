import 'package:dartz/dartz.dart';

import '/core/base_classes/base_list_response.dart';
import '/core/error/failures.dart';
import '/core/usecases/usecase.dart';
import '/features/stock/domain/repo/stock_repo.dart';

class GetCategoriesUseCase extends UseCase<BaseListResponse, NoParams> {
  final StockRepo stockRepo;
  GetCategoriesUseCase(this.stockRepo);
  @override
  Future<Either<Failure, BaseListResponse>> call(NoParams params) async {
    return await stockRepo.getAllCategories();
  }
}
