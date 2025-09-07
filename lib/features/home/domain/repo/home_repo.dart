import 'package:dartz/dartz.dart';

import '/core/base_classes/base_one_response.dart';
import '/core/error/failures.dart';
import '/features/home/domain/entity/terms_sales_returns.dart';

abstract class HomeRepo {
  Future<Either<Failure, TermsSalesReturnsEntity>> getTermsSalesReturns();
  Future<Either<Failure, BaseOneResponse>> getVendorInfo();
}
