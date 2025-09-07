import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '/core/base_classes/base_list_response.dart';
import '/core/usecases/usecase.dart';
import '/features/vendor_sales_returns/domain/vendor_use_case/get_vendor_returns_use_case.dart';

part 'vendor_returns_state.dart';

class VendorReturnsCubit extends Cubit<VendorReturnsState> {
  final GetVendorReturnsUseCase getReturnsUseCase;
  VendorReturnsCubit(this.getReturnsUseCase) : super(VendorReturnsInitial());

  Future<void> getData() async {
    emit(VendorReturnsLoading());
    try {
      final result = await getReturnsUseCase(NoParams());
      result.fold(
        (failure) =>
            emit(VendorReturnsError(errorMessage: failure.message.toString())),
        (resp) => emit(VendorReturnsSuccess(resp: resp)),
      );
    } catch (e) {
      emit(VendorReturnsError(errorMessage: e.toString()));
    }
  }
}
