// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';

import '/core/base_classes/base_one_response.dart';
import '/core/error/failures.dart';
import '/features/home/data/data_source/remote_data_source.dart';
import '/features/home/domain/entity/terms_sales_returns.dart';
import '/features/home/domain/repo/home_repo.dart';

class HomeRepoImpl extends HomeRepo {
  final HomeRemoteDataSource homeRemoteDataSource;
  HomeRepoImpl({required this.homeRemoteDataSource});
  @override
  Future<Either<Failure, TermsSalesReturnsEntity>>
  getTermsSalesReturns() async {
    try {
      final response = await homeRemoteDataSource.getTermsSalesReturns();
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, BaseOneResponse>> getVendorInfo() async {
    try {
      final response = await homeRemoteDataSource.getVendorInfo();
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
