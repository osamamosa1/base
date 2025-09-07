import '/core/error/exceptions.dart';
import '/features/vendor_sales_returns/data/model/vendor_sales_returns_resp_model.dart';
import '/injection_container.dart';

abstract class VendorRemoteDataSource {
  Future<VendorSalesReturnsRespModel> getRemoteVendorSales();
  Future<VendorSalesReturnsRespModel> getRemoteVendorSalesDetails(int id);
  Future<VendorSalesReturnsRespModel> getRemoteVendorReturns();
  Future<VendorSalesReturnsRespModel> getRemoteVendorReturnsDetails(int id);
}

class VendorRemoteDataSourceImpl extends VendorRemoteDataSource {
  @override
  Future<VendorSalesReturnsRespModel> getRemoteVendorSales() async {
    final String path = '/vendor/admin/sales';
    try {
      final response = await dioConsumer.get(path);
      if (response['status'] == 'success') {
        return VendorSalesReturnsRespModel.fromJson(response);
      }
      throw (ServerException(message: "error"));
    } on ServerException {
      rethrow;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<VendorSalesReturnsRespModel> getRemoteVendorSalesDetails(
    int id,
  ) async {
    final String path = '/vendor/admin/sales/details/$id';
    try {
      final response = await dioConsumer.get(path);
      if (response['status'] == 'success') {
        return VendorSalesReturnsRespModel.fromJson(response);
      }
      throw (ServerException(message: "error"));
    } on ServerException {
      rethrow;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<VendorSalesReturnsRespModel> getRemoteVendorReturns() async {
    final String path = '/vendor/admin/returns';
    try {
      final response = await dioConsumer.get(path);
      if (response['status'] == 'success') {
        return VendorSalesReturnsRespModel.fromJson(response);
      }
      throw (ServerException(message: "error"));
    } on ServerException {
      rethrow;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<VendorSalesReturnsRespModel> getRemoteVendorReturnsDetails(
    int id,
  ) async {
    final String path = '/vendor/admin/returns/details/$id';
    try {
      final response = await dioConsumer.get(path);
      if (response['status'] == 'success') {
        return VendorSalesReturnsRespModel.fromJson(response);
      }
      throw (ServerException(message: "error"));
    } on ServerException {
      rethrow;
    } catch (e) {
      rethrow;
    }
  }
}
