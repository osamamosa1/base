import '/features/stock/data/data_source/stock_remote_data_source.dart';
import '/features/stock/data/stock_repo_impl/stock_repo_impl.dart';
import '/features/stock/domain/repo/stock_repo.dart';
import '/features/stock/domain/use_case/get_categories_use_case.dart';
import '/features/stock/domain/use_case/get_stock_list_product_use_case.dart';
import '/features/stock/domain/use_case/search_list_product_use_case.dart';
import '/features/stock/presentaion/cubit/get_stock_categories_cubit/get_stock_categories_cubit.dart';
import '/features/stock/presentaion/cubit/get_stock_list_product_cubit/get_stock_list_product_cubit.dart';
import '/features/stock/presentaion/cubit/search_product_list_cubit/search_product_cubit.dart';
import '/injection_container.dart';

final _sl = ServiceLocator.instance;

Future<void> initStockFeatureInjection() async {
  ///-> Cubits
  _sl.registerFactory<GetStockCategoriesCubit>(
    () => GetStockCategoriesCubit(getCategoriesUseCase: _sl()),
  );
  _sl.registerFactory<GetStockListProductCubit>(
    () => GetStockListProductCubit(_sl()),
  );
  _sl.registerFactory<SearchProductistCubit>(
    () => SearchProductistCubit(_sl()),
  );

  ///-> UseCases
  _sl.registerLazySingleton<GetCategoriesUseCase>(
    () => GetCategoriesUseCase(_sl()),
  );

  _sl.registerLazySingleton<GetProductsUseCase>(
    () => GetProductsUseCase(_sl()),
  );

  _sl.registerLazySingleton<SearchListProductUseCase>(
    () => SearchListProductUseCase(_sl()),
  );
  // Repository
  _sl.registerLazySingleton<StockRepo>(
    () => StockRepoImpl(stockRemoteDataSource: _sl()),
  );

  ///-> DataSource
  _sl.registerLazySingleton<StockRemoteDataSource>(
    () => StockRemoteDataSourceImpl(),
  );
}
