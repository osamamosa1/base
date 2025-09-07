import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '/core/usecases/usecase.dart';
import '/features/auth/domain/entities/ads_entity.dart';
import '/features/auth/domain/usecases/new_usecases/get_ads_usecase.dart';

part 'ads_state.dart';

class AdsCubit extends Cubit<AdsState> {
  final GetAdsUsecase getAdsUsecase;
  AdsCubit(this.getAdsUsecase) : super(AdsInitial());

  Future<void> getData() async {
    emit(AdsLoading());
    try {
      final result = await getAdsUsecase(NoParams());
      result.fold(
        (failure) => emit(AdsError(errorMessage: failure.message.toString())),
        (resp) => emit(AdsSuccess(resp: resp)),
      );
    } catch (e) {
      log(e.toString());
      emit(AdsError(errorMessage: e.toString()));
    }
  }
}
