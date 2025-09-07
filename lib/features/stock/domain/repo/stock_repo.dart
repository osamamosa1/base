import 'package:dartz/dartz.dart';

import '/core/base_classes/base_list_response.dart';
import '/core/error/failures.dart';

abstract class StockRepo {
  Future<Either<Failure, BaseListResponse>> getAllCategories();
  Future<Either<Failure, BaseListResponse>> getStockListProduct(
    int categoryIndex,
  );
  Future<Either<Failure, BaseListResponse>> searchListProduct(
    String productName,
  );
}
