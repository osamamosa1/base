import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '/core/base_classes/base_list_response.dart';
import '/features/vendor_sales_returns/domain/vendor_use_case/get_sales_details_use_case.dart';

part 'vendor_sales_details_state.dart';

class VendorSalesDetailsCubit extends Cubit<VendorSalesDetailsState> {
  final GetVendorSalesDetailsUseCase getSalesDetailsUseCase;
  VendorSalesDetailsCubit(this.getSalesDetailsUseCase)
    : super(VendorSalesDetailsInitial());

  Future<void> getDetails(int id) async {
    emit(VendorSalesDetailsLoading());
    try {
      final result = await getSalesDetailsUseCase(id);
      result.fold(
        (failure) => emit(
          VendorSalesDetailsError(errorMessage: failure.message.toString()),
        ),
        (resp) => emit(VendorSalesDetailSuccess(resp: resp)),
      );
    } catch (e) {
      emit(VendorSalesDetailsError(errorMessage: e.toString()));
    }
  }
}
