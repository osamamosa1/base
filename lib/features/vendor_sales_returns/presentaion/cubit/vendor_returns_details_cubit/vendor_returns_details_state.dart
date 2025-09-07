part of 'vendor_returns_details_cubit.dart';

abstract class VendorReturnsDetailsState extends Equatable {
  const VendorReturnsDetailsState();

  @override
  List<Object> get props => [];
}

class VendorReturnsDetailsInitial extends VendorReturnsDetailsState {}

class VendorReturnsDetailsLoading extends VendorReturnsDetailsState {}

class VendorReturnsDetailSuccess extends VendorReturnsDetailsState {
  final BaseListResponse resp;
  const VendorReturnsDetailSuccess({required this.resp});
}

class VendorReturnsDetailsError extends VendorReturnsDetailsState {
  final String? errorMessage;
  const VendorReturnsDetailsError({required this.errorMessage});
}
