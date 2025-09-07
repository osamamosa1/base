import 'package:dartz/dartz.dart';

import '/core/base_classes/base_list_response.dart';
import '/core/error/failures.dart';

abstract class VendorRepo {
  Future<Either<Failure, BaseListResponse>> getVendorSales();
  Future<Either<Failure, BaseListResponse>> getVendorSalesDetails(int id);
  Future<Either<Failure, BaseListResponse>> getVendorReturns();
  Future<Either<Failure, BaseListResponse>> getVendorReturnsDetails(int id);
}
