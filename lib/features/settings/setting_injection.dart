import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '/features/settings/data/data_source/setting_remote_data_source.dart';
import '/features/settings/domain/repo/setting_repo.dart';
import '/features/settings/domain/use_case/contact_us_use_case.dart';
import '/features/settings/domain/use_case/get_support_phone_use_case.dart';
import '/features/settings/domain/use_case/setting_use_case.dart';
import '/features/settings/presentaion/cubit/change_password_cubit/change_password_cubit.dart';
import '/features/settings/presentaion/cubit/contact_us_cubit/contact_us_cubit.dart';
import '/features/settings/presentaion/cubit/get_support_phone_cubit/get_support_phone_cubit.dart';
import '/injection_container.dart';
import 'data/repo_impl/remote_repo_impl.dart';

final _sl = ServiceLocator.instance;

Future<void> initsettingFeatureInjection() async {
  ///-> Cubits
  _sl.registerFactory<ChangePasswordCubit>(() => ChangePasswordCubit(_sl()));
  _sl.registerFactory<ContactUsCubit>(() => ContactUsCubit(_sl()));
  _sl.registerFactory<SupportPhoneCubit>(() => SupportPhoneCubit(_sl()));

  ///-> UseCases
  _sl.registerLazySingleton<SettingUseCase>(() => SettingUseCase(_sl()));
  _sl.registerLazySingleton<ContactUsUseCase>(() => ContactUsUseCase(_sl()));
  _sl.registerLazySingleton<GetSupportPhoneUseCase>(
    () => GetSupportPhoneUseCase(_sl()),
  );
  // Repository
  _sl.registerLazySingleton<SettingRepo>(
    () => SettingRemoteRepoImpl(settingRemoteDataSource: _sl()),
  );

  ///-> DataSource
  _sl.registerLazySingleton<SettingRemoteDataSource>(
    () => SettingRemoteDataSourceImpl(),
  );
}

///-> BlocProvider
List<BlocProvider> get settingBlocs => <BlocProvider>[
  //----------------new----------
  BlocProvider<ChangePasswordCubit>(
    create: (BuildContext context) => _sl<ChangePasswordCubit>(),
  ),

  BlocProvider<ContactUsCubit>(
    create: (BuildContext context) => _sl<ContactUsCubit>(),
  ),
];
