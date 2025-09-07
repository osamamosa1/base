part of 'offline_sales_cubit.dart';

abstract class OfflineSalesState extends Equatable {
  const OfflineSalesState();

  @override
  List<Object> get props => [];
}

class OfflineSalesInitial extends OfflineSalesState {}

class OfflineSalesLoadingState extends OfflineSalesState {
  final bool isLoading;
  const OfflineSalesLoadingState(this.isLoading);
}

class OfflineSalesFailure extends OfflineSalesState {
  final String message;
  const OfflineSalesFailure({required this.message});
}

class GetDataBaseState extends OfflineSalesState {
  final List<Map<String, dynamic>> data;
  const GetDataBaseState({required this.data});
}
