// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '/core/usecases/usecase.dart';
import '/features/home/domain/entity/terms_sales_returns.dart';
import '/features/home/domain/use_case/home_use_case.dart';

part 'home_cubit_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetHomeUseCase getHomeUseCase;
  HomeCubit(this.getHomeUseCase) : super(HomeInitialState());

  Future<void> getTermsSalesReturns(NoParams params) async {
    emit(HomeLoadingState());
    try {
      final result = await getHomeUseCase.call(params);

      result.fold(
        (failure) =>
            emit(HomeErrorState(errorMessage: failure.message.toString())),
        (resp) => emit(HomeSuccessState(termsSalesReturnsEntity: resp)),
      );
    } catch (e) {
      emit(HomeErrorState(errorMessage: e.toString()));
    }
  }
}
