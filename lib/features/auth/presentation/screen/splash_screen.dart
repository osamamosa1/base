import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '/features/auth/presentation/cubit/ads_cubit/ads_cubit.dart';
import '../../../../config/routes/app_routes.dart';
import '../../../../core/utils/enums.dart';
import '../../../../injection_container.dart';
import '../cubit/auto_login/auto_login_cubit.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
  }

  getUserCycle() async {
    context.read<AutoLoginCubit>().getUserCycle();
  }

  void injectLocalizationAndColors() {
    // inject for once time
    try {
      // appLocalizations;
      colors;
    } catch (e) {
      // ServiceLocator.injectAppLocalizations(context: context);
      ServiceLocator.injectAppColors(context: context);
    }
  }

  @override
  Widget build(BuildContext context) {
    injectLocalizationAndColors();
    log('Localizations: ${appLocalizations.locale?.languageCode}');
    return BlocListener<AutoLoginCubit, AutoLoginState>(
      listener: (context, state) {
        // log('UserType: ${state.userCycle}');
        state is AutoLoginUserCycleState ? _goNext(state.userCycle) : () {};
      },
      child: Scaffold(
        backgroundColor: colors.backGround,
        body: Column(
          children: [
            Expanded(
              child: Center(
                child: Container(
                  height: 136.h,
                  width: 176.w,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/images/splash_logo.png"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
            BlocConsumer<AdsCubit, AdsState>(
              listener: (context, adsState) {
                if (adsState is AdsSuccess) {
                  if (adsState.resp.isNotEmpty) {
                    Navigator.pushReplacementNamed(
                      context,
                      Routes.onBoardingRoute,
                      arguments: adsState.resp,
                    );
                  } else {
                    getUserCycle();
                  }
                }
              },
              builder: (context, adsState) {
                return adsState is AdsLoading
                    ? Center(child: CircularProgressIndicator())
                    : SizedBox();
              },
            ),
          ],
        ),
      ),
    );
  }

  _goNext(UserCycle userCycle) {
    //todo this Routes.loginScreenRoute.

    if (userCycle == UserCycle.firstOpen) {
      Navigator.pushReplacementNamed(context, Routes.loginScreenRoute);
    } else if (userCycle == UserCycle.login) {
      Navigator.pushReplacementNamed(context, Routes.loginScreenRoute);
    } else if (userCycle == UserCycle.auth) {
      Navigator.pushReplacementNamed(context, Routes.mainPageRoute);
    } else {
      Navigator.pushReplacementNamed(context, Routes.loginScreenRoute);
    }
  }
}
