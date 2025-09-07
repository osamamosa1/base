part of 'vendor_sales_details_cubit.dart';

abstract class VendorSalesDetailsState extends Equatable {
  const VendorSalesDetailsState();

  @override
  List<Object> get props => [];
}

class VendorSalesDetailsInitial extends VendorSalesDetailsState {}

class VendorSalesDetailsLoading extends VendorSalesDetailsState {}

class VendorSalesDetailSuccess extends VendorSalesDetailsState {
  final BaseListResponse resp;
  const VendorSalesDetailSuccess({required this.resp});
}

class VendorSalesDetailsError extends VendorSalesDetailsState {
  final String? errorMessage;
  const VendorSalesDetailsError({required this.errorMessage});
}
