import 'package:equatable/equatable.dart';

import '/core/base_classes/base_list_response.dart';

abstract class VendorSalesState extends Equatable {
  const VendorSalesState();

  @override
  List<Object> get props => [];
}

class VendorSalesInitial extends VendorSalesState {}

class VendorSalesLoading extends VendorSalesState {}

class VendorSalesSuccess extends VendorSalesState {
  final BaseListResponse resp;
  const VendorSalesSuccess({required this.resp});
}

class VendorSalesError extends VendorSalesState {
  final String? errorMessage;
  const VendorSalesError({this.errorMessage});
}
