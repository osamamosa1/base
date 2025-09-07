// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';

import '/core/base_classes/base_list_response.dart';
import '/core/error/failures.dart';
import '/features/vendor_sales_returns/data/data_source/vendor_remote_data_source.dart';
import '/features/vendor_sales_returns/domain/vendor_repo/vendor_repo.dart';

class VendorRepoImpl extends VendorRepo {
  final VendorRemoteDataSource vendorRemoteDataSource;
  VendorRepoImpl(this.vendorRemoteDataSource);
  @override
  Future<Either<Failure, BaseListResponse>> getVendorSales() async {
    try {
      final response = await vendorRemoteDataSource.getRemoteVendorSales();
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, BaseListResponse>> getVendorSalesDetails(
    int id,
  ) async {
    try {
      final response = await vendorRemoteDataSource.getRemoteVendorSalesDetails(
        id,
      );
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, BaseListResponse>> getVendorReturns() async {
    try {
      final response = await vendorRemoteDataSource.getRemoteVendorReturns();
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, BaseListResponse>> getVendorReturnsDetails(
    int id,
  ) async {
    try {
      final response = await vendorRemoteDataSource
          .getRemoteVendorReturnsDetails(id);
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
