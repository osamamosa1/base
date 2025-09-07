import 'package:bloc/bloc.dart';

import '/core/usecases/usecase.dart';
import '/features/home/domain/use_case/get_user_profile_use_case.dart';
import '/features/home/presentation/cubit/get_vendor_info_cubit/get_vendor_info_state.dart';

class GetVendorInfoCubit extends Cubit<GetVendorInfoState> {
  final GetVendorInfoUseCase getVendorInfoUseCase;
  GetVendorInfoCubit(this.getVendorInfoUseCase) : super(GetVendorInfoInitial());
  Future<void> getVendorInfo(NoParams params) async {
    emit(GetVendorInfoLoadingState());
    try {
      final result = await getVendorInfoUseCase.call(params);

      result.fold(
        (failure) => emit(
          GetVendorInfoErrorState(errorMessage: failure.message.toString()),
        ),
        (resp) => emit(GetVendorInfoSuccessState(resp: resp)),
      );
    } catch (e) {
      emit(GetVendorInfoErrorState(errorMessage: e.toString()));
    }
  }
}
