// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '/core/base_classes/base_list_response.dart';
import '/features/stock/domain/use_case/search_list_product_use_case.dart';

part 'search_product_state.dart';

class SearchProductistCubit extends Cubit<SearchProductListState> {
  final SearchListProductUseCase searchListProductUseCase;
  SearchProductistCubit(this.searchListProductUseCase)
    : super(SearchProductInitial());
  Future<void> searchProduct(String productName) async {
    emit(SearchProductListLoading());
    try {
      final result = await searchListProductUseCase.call(productName);
      result.fold(
        (failure) => emit(SearchProductListError(failure.message.toString())),
        (response) => emit(SearchProductListSuccess(response)),
      );
    } catch (e) {
      emit(SearchProductListError(e.toString()));
    }
  }

  clearSearch() {
    emit(SearchProductInitial());
  }
}
