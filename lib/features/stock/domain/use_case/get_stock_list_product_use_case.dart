import 'package:dartz/dartz.dart';

import '/core/base_classes/base_list_response.dart';
import '/core/error/failures.dart';
import '/core/usecases/usecase.dart';
import '/features/stock/domain/repo/stock_repo.dart';

class GetProductsUseCase extends UseCase<BaseListResponse, int> {
  final StockRepo stockRepo;
  GetProductsUseCase(this.stockRepo);
  @override
  Future<Either<Failure, BaseListResponse>> call(int params) async {
    return await stockRepo.getStockListProduct(params);
  }
}
