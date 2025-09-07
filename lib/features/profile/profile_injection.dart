import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '/features/profile/data/datasources/profile_remote_data_source.dart';
import '/features/profile/data/repositories/profile_repo_impl.dart';
import '/features/profile/domain/repositories/profile_repo.dart';
import '/features/profile/domain/usecases/change_password_use_case.dart';
import '/features/profile/domain/usecases/edit_profile_usecase.dart';
import '/features/profile/domain/usecases/get_user_usecase.dart';
import '/features/profile/domain/usecases/responsed_to_friend_request_use_case.dart';
import '/features/profile/presentation/cubit/edit_profile_cubit/edit_profile_cubit.dart';
import '/features/profile/presentation/cubit/respond_to_friend_request/respond_to_friend_request_cubit.dart';
import '/injection_container.dart';

final _sl = ServiceLocator.instance;

Future<void> initProfileFeatureInjection() async {
  ///-> Cubits
  ///--------respond to friend request
//  _sl.registerFactory<ChangePasswordCubit>(() => ChangePasswordCubit(_sl()));
  _sl.registerFactory<RespondToFriendRequestCubit>(
    () => RespondToFriendRequestCubit(_sl()),
  );
  _sl.registerFactory<EditProfileCubit>(
    () => EditProfileCubit(editProfileUseCase: _sl()),
  );

  ///-> UseCases
  _sl.registerFactory<ChangePasswordUseCase>(
    () => ChangePasswordUseCase(profileRepository: _sl()),
  );
  _sl.registerFactory<ResponsedToFriendRequestUseCase>(
    () => ResponsedToFriendRequestUseCase(_sl()),
  );
  _sl.registerFactory<GetUserUsecase>(() => GetUserUsecase(repository: _sl()));
  _sl.registerFactory<EditProfileUseCase>(
    () => EditProfileUseCase(profileRepo: _sl()),
  );

  // Repository
  _sl.registerFactory<ProfileRepo>(() => ProfileRepoImpl(remote: _sl()));

  ///-> DataSource
  _sl.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(),
  );
}

///-> BlocProvider
List<BlocProvider> get profileBlocs => <BlocProvider>[
  //----------------new----------
  // BlocProvider<ChangePasswordCubit>(
  //   create: (BuildContext context) => _sl<ChangePasswordCubit>(),
  // ),
  BlocProvider<RespondToFriendRequestCubit>(
    create: (BuildContext context) => _sl<RespondToFriendRequestCubit>(),
  ),
];
