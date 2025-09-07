import '/features/vendor_sales_returns/data/data_source/vendor_remote_data_source.dart';
import '/features/vendor_sales_returns/data/vendor_repo_impl/vendor_repo_impl.dart';
import '/features/vendor_sales_returns/domain/vendor_repo/vendor_repo.dart';
import '/features/vendor_sales_returns/domain/vendor_use_case/get_sales_details_use_case.dart';
import '/features/vendor_sales_returns/domain/vendor_use_case/get_sales_use_case.dart';
import '/features/vendor_sales_returns/domain/vendor_use_case/get_vendor_returns_details_use_case.dart';
import '/features/vendor_sales_returns/domain/vendor_use_case/get_vendor_returns_use_case.dart';
import '/features/vendor_sales_returns/presentaion/cubit/vendor_returns_cubit/vendor_returns_cubit.dart';
import '/features/vendor_sales_returns/presentaion/cubit/vendor_returns_details_cubit/vendor_returns_details_cubit.dart';
import '/features/vendor_sales_returns/presentaion/cubit/vendor_sales_cubit/vendor_sales_cubit.dart';
import '/features/vendor_sales_returns/presentaion/cubit/vendor_sales_details_cubit/vendor_sales_details_cubit.dart';
import '/injection_container.dart';

final _sl = ServiceLocator.instance;

Future<void> initVendorFeatureInjection() async {
  ///-> Cubits

  _sl.registerFactory<VendorSalesCubit>(() => VendorSalesCubit(_sl()));
  _sl.registerFactory<VendorSalesDetailsCubit>(
    () => VendorSalesDetailsCubit(_sl()),
  );
  _sl.registerFactory<VendorReturnsCubit>(() => VendorReturnsCubit(_sl()));
  _sl.registerFactory<VendorReturnsDetailsCubit>(
    () => VendorReturnsDetailsCubit(_sl()),
  );

  ///-> UseCases

  _sl.registerLazySingleton<GetVendorSalesUseCase>(
    () => GetVendorSalesUseCase(_sl()),
  );
  _sl.registerLazySingleton<GetVendorSalesDetailsUseCase>(
    () => GetVendorSalesDetailsUseCase(_sl()),
  );
  _sl.registerLazySingleton<GetVendorReturnsUseCase>(
    () => GetVendorReturnsUseCase(_sl()),
  );
  _sl.registerLazySingleton<GetVendorReturnsDetailsUseCase>(
    () => GetVendorReturnsDetailsUseCase(vendorRepo: _sl()),
  );

  // Repository
  _sl.registerLazySingleton<VendorRepo>(() => VendorRepoImpl(_sl()));

  ///-> DataSource
  _sl.registerLazySingleton<VendorRemoteDataSource>(
    () => VendorRemoteDataSourceImpl(),
  );
}
