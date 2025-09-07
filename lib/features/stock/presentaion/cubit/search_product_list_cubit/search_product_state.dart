part of 'search_product_cubit.dart';

abstract class SearchProductListState extends Equatable {
  const SearchProductListState();

  @override
  List<Object> get props => [];
}

class SearchProductInitial extends SearchProductListState {}
class SearchProductListLoading extends SearchProductListState {}
class SearchProductListSuccess extends SearchProductListState {
  final BaseListResponse resp;
  const SearchProductListSuccess(this.resp);
  @override
  List<Object> get props => [resp];
}
class SearchProductListError extends SearchProductListState {
  final String errorMessage;

  const SearchProductListError(this.errorMessage);

  @override
  List<Object> get props => [errorMessage];
}
