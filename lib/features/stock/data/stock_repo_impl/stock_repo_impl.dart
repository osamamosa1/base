import 'package:dartz/dartz.dart';

import '/core/base_classes/base_list_response.dart';
import '/core/error/exceptions.dart';
import '/core/error/failures.dart';
import '/features/stock/data/data_source/stock_remote_data_source.dart';
import '/features/stock/domain/repo/stock_repo.dart';

class StockRepoImpl extends StockRepo {
  final StockRemoteDataSource stockRemoteDataSource;
  StockRepoImpl({required this.stockRemoteDataSource});
  @override
  Future<Either<Failure, BaseListResponse>> getAllCategories() async {
    try {
      final response = await stockRemoteDataSource.getRemoteCategories();
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, BaseListResponse>> getStockListProduct(
    int categoryIndex,
  ) async {
    try {
      final response = await stockRemoteDataSource.getStockListProduct(
        categoryIndex,
      );
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, BaseListResponse>> searchListProduct(
    String productName,
  ) async {
    try {
      final response = await stockRemoteDataSource.searchListProduct(
        productName,
      );
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
