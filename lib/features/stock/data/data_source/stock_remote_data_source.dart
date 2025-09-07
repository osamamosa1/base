import '/core/error/exceptions.dart';
import '/features/stock/data/model/get_stock_categories_resp_model.dart';
import '/features/stock/data/model/products_resp_model.dart';
import '/injection_container.dart';

abstract class StockRemoteDataSource {
  Future<CategoriesRespModel> getRemoteCategories();
  Future<ProductsRespModel> getStockListProduct(int categoryIndex);
  Future<ProductsRespModel> searchListProduct(String productName);
}

class StockRemoteDataSourceImpl implements StockRemoteDataSource {
  @override
  Future<CategoriesRespModel> getRemoteCategories() async {
    final String url = '/get_list_category';

    try {
      final response = await dioConsumer.get(url);

      return CategoriesRespModel.fromJson(response);
    } on ServerException catch (e) {
      throw ServerException(message: e.message.toString());
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ProductsRespModel> getStockListProduct(int categoryIndex) async {
    final String url = '/get_list_product';

    try {
      final response = await dioConsumer.get(
        url,
        queryParameters: {'category': categoryIndex},
      );
      if (response['status'] == 'success') {
        return ProductsRespModel.fromJson(response);
      }
      throw ServerException(message: response['message'] ?? "error");
    } on ServerException catch (e) {
      throw ServerException(message: e.message.toString());
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ProductsRespModel> searchListProduct(String productName) async {
    final String url = '/get_list_product';

    try {
      final response = await dioConsumer.get(
        url,
        queryParameters: {'search': productName},
      );
      return ProductsRespModel.fromJson(response);
    } on ServerException catch (e) {
      throw ServerException(message: e.message.toString());
    } catch (e) {
      rethrow;
    }
  }
}
