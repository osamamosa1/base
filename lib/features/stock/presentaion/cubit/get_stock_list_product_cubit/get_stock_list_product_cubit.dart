// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '/core/base_classes/base_list_response.dart';
import '/features/stock/domain/use_case/get_stock_list_product_use_case.dart';

part 'get_stock_list_product_state.dart';

class GetStockListProductCubit extends Cubit<GetStockListProductState> {
  final GetProductsUseCase getProductsUseCase;

  GetStockListProductCubit(this.getProductsUseCase)
    : super(GetStockListProductInitial());
  Future<void> getProducts(int categoryIndex) async {
    emit(GetStockListProductLoading());
    try {
      final response = await getProductsUseCase(categoryIndex);
      response.fold(
        (failure) =>
            emit(GetStockListProductError(message: failure.message.toString())),
        (data) => emit(GetStockListProductSuccess(response: data)),
      );
    } catch (e) {
      emit(GetStockListProductError(message: e.toString()));
    }
  }
}
