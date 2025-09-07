import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '/core/base_classes/base_list_response.dart';
import '/features/vendor_sales_returns/domain/vendor_use_case/get_vendor_returns_details_use_case.dart';

part 'vendor_returns_details_state.dart';

class VendorReturnsDetailsCubit extends Cubit<VendorReturnsDetailsState> {
  final GetVendorReturnsDetailsUseCase getReturnsDetailsUseCase;
  VendorReturnsDetailsCubit(this.getReturnsDetailsUseCase)
    : super(VendorReturnsDetailsInitial());

  Future<void> getDetails(int id) async {
    emit(VendorReturnsDetailsLoading());
    try {
      final result = await getReturnsDetailsUseCase.call(id);
      result.fold(
        (failure) => emit(
          VendorReturnsDetailsError(errorMessage: failure.message.toString()),
        ),
        (resp) => emit(VendorReturnsDetailSuccess(resp: resp)),
      );
    } catch (e) {
      emit(VendorReturnsDetailsError(errorMessage: e.toString()));
    }
  }
}
