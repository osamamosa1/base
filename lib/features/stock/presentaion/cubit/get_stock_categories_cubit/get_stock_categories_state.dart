part of 'get_stock_categories_cubit.dart';

abstract class GetStockCategoriesState extends Equatable {
  const GetStockCategoriesState();

  @override
  List<Object> get props => [];
}

class GetStockCategoriesInitial extends GetStockCategoriesState {}
class GetStockCategoriesLoading extends GetStockCategoriesState {}
class GetStockCategoriesSuccess extends GetStockCategoriesState {
  final BaseListResponse resp;
  const GetStockCategoriesSuccess({required this.resp});
  @override
  List<Object> get props => [resp];
}
class GetStockCategoriesError extends GetStockCategoriesState {
  final String message;
  const GetStockCategoriesError({required this.message});

  @override
  List<Object> get props => [message];
}


