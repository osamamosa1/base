import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '/features/home/data/data_source/remote_data_source.dart';
import '/features/home/data/repo_impl/repo_impl.dart';
import '/features/home/domain/repo/home_repo.dart';
import '/features/home/domain/use_case/get_user_profile_use_case.dart';
import '/features/home/domain/use_case/home_use_case.dart';
import '/features/home/presentation/cubit/get_vendor_info_cubit/get_vendor_info_cubit.dart';
import '/features/home/presentation/cubit/home_cubit/home_cubit_cubit.dart';
import '/features/home/presentation/cubit/offline_sale_cubit/offline_sales_cubit.dart';
import '/injection_container.dart';

final _sl = ServiceLocator.instance;

Future<void> initHomeFeatureInjection() async {
  ///-> Cubits
  _sl.registerFactory<HomeCubit>(() => HomeCubit(_sl()));
  _sl.registerFactory<GetVendorInfoCubit>(() => GetVendorInfoCubit(_sl()));
  _sl.registerFactory<OfflineSalesCubit>(() => OfflineSalesCubit());

  ///-> UseCases
  _sl.registerFactory<GetHomeUseCase>(() => GetHomeUseCase(homeRepo: _sl()));
  _sl.registerFactory<GetVendorInfoUseCase>(() => GetVendorInfoUseCase(_sl()));

  // Repository
  _sl.registerFactory<HomeRepo>(
    () => HomeRepoImpl(homeRemoteDataSource: _sl()),
  );

  ///-> DataSource
  _sl.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSourceImpl(dioConsumer: _sl()),
  );
}

///-> BlocProvider
List<BlocProvider> get homeBlocs => <BlocProvider>[
  //----------------new----------
  BlocProvider<HomeCubit>(create: (BuildContext context) => _sl<HomeCubit>()),
  BlocProvider<GetVendorInfoCubit>(
    create: (BuildContext context) => _sl<GetVendorInfoCubit>(),
  ),
];
