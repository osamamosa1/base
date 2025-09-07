import 'package:equatable/equatable.dart';

import '/core/base_classes/base_one_response.dart';

abstract class GetVendorInfoState extends Equatable {
  const GetVendorInfoState();

  @override
  List<Object> get props => [];
}

class GetVendorInfoInitial extends GetVendorInfoState {}

class GetVendorInfoLoadingState extends GetVendorInfoState {}

class GetVendorInfoSuccessState extends GetVendorInfoState {
  final BaseOneResponse resp;
  const GetVendorInfoSuccessState({required this.resp});
  @override
  List<Object> get props => [resp];
}

class GetVendorInfoErrorState extends GetVendorInfoState {
  final String errorMessage;
  const GetVendorInfoErrorState({required this.errorMessage});
  @override
  List<Object> get props => [errorMessage];
}
