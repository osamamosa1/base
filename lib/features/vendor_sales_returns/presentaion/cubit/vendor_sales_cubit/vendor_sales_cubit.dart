// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:bloc/bloc.dart';

import '/core/usecases/usecase.dart';
import '/features/vendor_sales_returns/presentaion/cubit/vendor_sales_cubit/vendor_sales_state.dart';
import '../../../domain/vendor_use_case/get_sales_use_case.dart';

class VendorSalesCubit extends Cubit<VendorSalesState> {
  final GetVendorSalesUseCase getSalesUseCase;
  VendorSalesCubit(this.getSalesUseCase) : super(VendorSalesInitial());

  Future<void> getData() async {
    emit(VendorSalesLoading());
    try {
      final result = await getSalesUseCase(NoParams());
      result.fold(
        (failure) =>
            emit(VendorSalesError(errorMessage: failure.message.toString())),
        (resp) => emit(VendorSalesSuccess(resp: resp)),
      );
    } catch (e) {
      emit(VendorSalesError(errorMessage: e.toString()));
    }
  }
}
