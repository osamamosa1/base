import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '/core/services/local_database/database_helper.dart';
import '/core/utils/log_utils.dart';

part 'offline_sales_state.dart';

class OfflineSalesCubit extends Cubit<OfflineSalesState> {
  OfflineSalesCubit() : super(OfflineSalesInitial());
  bool isLoading = false;

  void changeLoadingView() {
    isLoading = !isLoading;
    emit(OfflineSalesLoadingState(isLoading));
  }

  deleteNote(params) async {
    await DBHelper.delete(params.id ?? '');
  }

  getData() async {
    changeLoadingView();
    try {
      final List<Map<String, dynamic>> list = await DBHelper.getList();

      // List<GeneralParams> finalList =
      // list.map((data) => data).toList();

      Log.e('get Success');
      emit(GetDataBaseState(data: list));
    } catch (e) {
      Log.e('OfflineSalesFailure ${e.toString()}');
      emit(OfflineSalesFailure(message: e.toString()));
    }
  }
}
