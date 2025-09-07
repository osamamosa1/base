import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '/core/base_classes/base_list_response.dart';
import '/core/usecases/usecase.dart';
import '/features/stock/domain/use_case/get_categories_use_case.dart';

part 'get_stock_categories_state.dart';

class GetStockCategoriesCubit extends Cubit<GetStockCategoriesState> {
  final GetCategoriesUseCase getCategoriesUseCase;
  GetStockCategoriesCubit({required this.getCategoriesUseCase})
    : super(GetStockCategoriesInitial());
  Future<void> getStockCategories() async {
    emit(GetStockCategoriesLoading());
    try {
      final result = await getCategoriesUseCase.call(NoParams());
      result.fold(
        (failure) =>
            emit(GetStockCategoriesError(message: failure.message.toString())),
        (response) => emit(GetStockCategoriesSuccess(resp: response)),
      );
    } catch (e) {
      emit(GetStockCategoriesError(message: e.toString()));
    }
  }
}
