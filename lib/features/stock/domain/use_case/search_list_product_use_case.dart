import 'package:dartz/dartz.dart';

import '/core/base_classes/base_list_response.dart';
import '/core/error/failures.dart';
import '/core/usecases/usecase.dart';
import '/features/stock/domain/repo/stock_repo.dart';

class SearchListProductUseCase extends UseCase<BaseListResponse, String> {
  final StockRepo stockRepo;
  SearchListProductUseCase(this.stockRepo);
  @override
  Future<Either<Failure, BaseListResponse>> call(String params) async {
    return await stockRepo.searchListProduct(params);
  }
}
