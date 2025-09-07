part of 'get_stock_list_product_cubit.dart';

abstract class GetStockListProductState extends Equatable {
  const GetStockListProductState();

  @override
  List<Object> get props => [];
}

class GetStockListProductInitial extends GetStockListProductState {}
class GetStockListProductLoading extends GetStockListProductState {}
class GetStockListProductSuccess extends GetStockListProductState {
  final BaseListResponse response;

  const GetStockListProductSuccess({required this.response});

  @override
  List<Object> get props => [response];
}
class GetStockListProductError extends GetStockListProductState {
  final String message;

  const GetStockListProductError({required this.message});

  @override
  List<Object> get props => [message];
}


