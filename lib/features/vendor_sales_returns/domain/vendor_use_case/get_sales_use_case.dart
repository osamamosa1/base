// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:dartz/dartz.dart';

import '/core/base_classes/base_list_response.dart';
import '/core/error/failures.dart';
import '/core/usecases/usecase.dart';
import '/features/vendor_sales_returns/domain/vendor_repo/vendor_repo.dart';

class GetVendorSalesUseCase extends UseCase<BaseListResponse, NoParams> {
  final VendorRepo vendorRepo;
  GetVendorSalesUseCase(this.vendorRepo);
  @override
  Future<Either<Failure, BaseListResponse>> call(NoParams params) async =>
      await vendorRepo.getVendorSales();
}
