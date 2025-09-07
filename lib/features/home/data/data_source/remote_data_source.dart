// ignore_for_file: public_member_api_docs, sort_constructors_first
import '/core/api/dio_consumer.dart';
import '/core/error/exceptions.dart';
import '/features/home/data/model/get_user_profile_response_model.dart';
import '/features/home/data/model/terms_sales_returns_model.dart';

abstract class HomeRemoteDataSource {
  Future<TermsSalesReturnsRespModel> getTermsSalesReturns();
  Future<GetVendorInfoResponseModel> getVendorInfo();
}

class HomeRemoteDataSourceImpl extends HomeRemoteDataSource {
  final DioConsumer dioConsumer;
  HomeRemoteDataSourceImpl({required this.dioConsumer});
  @override
  Future<TermsSalesReturnsRespModel> getTermsSalesReturns() async {
    final String path = '/sales/return/term';
    try {
      final response = await dioConsumer.get(path);
      if (response['status'] == 'success') {
        return TermsSalesReturnsRespModel.fromJson(response);
      }
      throw (ServerException(message: response.message.toString()));
    } on ServerException {
      rethrow;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<GetVendorInfoResponseModel> getVendorInfo() async {
    final String path = '/myProfile';
    try {
      final response = await dioConsumer.get(path);
      return GetVendorInfoResponseModel.fromJson(response);
    } on ServerException catch (e) {
      throw ServerException(message: e.toString());
    } catch (e) {
      rethrow;
    }
  }
}
