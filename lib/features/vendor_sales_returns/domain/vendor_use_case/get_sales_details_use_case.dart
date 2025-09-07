// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:dartz/dartz.dart';

import '/core/base_classes/base_list_response.dart';
import '/core/error/failures.dart';
import '/core/usecases/usecase.dart';
import '/features/vendor_sales_returns/domain/vendor_repo/vendor_repo.dart';

class GetVendorSalesDetailsUseCase extends UseCase<BaseListResponse, int> {
  final VendorRepo vendorRepo;
  GetVendorSalesDetailsUseCase(this.vendorRepo);
  @override
  Future<Either<Failure, BaseListResponse>> call(int params) async =>
      await vendorRepo.getVendorSalesDetails(params);
}
