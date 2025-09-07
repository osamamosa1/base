part of 'vendor_returns_cubit.dart';

abstract class VendorReturnsState extends Equatable {
  const VendorReturnsState();

  @override
  List<Object> get props => [];
}

class VendorReturnsInitial extends VendorReturnsState {}

class VendorReturnsLoading extends VendorReturnsState {}

class VendorReturnsSuccess extends VendorReturnsState {
  final BaseListResponse resp;
  const VendorReturnsSuccess({
    required this.resp,
  });
}

class VendorReturnsError extends VendorReturnsState {
  final String? errorMessage;
  const VendorReturnsError({
    this.errorMessage,
  });
}
