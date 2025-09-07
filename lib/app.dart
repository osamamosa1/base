import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '/config/locale/app_localizations.dart';
import '/core/api/auth_event_bus.dart';
import '/core/services/notifications/notification_service.dart';
import '/core/widgets/custom_alert.dart';
import '/features/home/home_injection.dart';
import '/features/profile/profile_injection.dart';
import '/features/settings/setting_injection.dart';
import '/features/tabbar/tabbar_injection.dart';
import '/injection_container.dart';
import 'config/locale/app_localizations_setup.dart';
import 'config/routes/app_routes.dart';
import 'config/themes/app_theme.dart';
import 'core/utils/app_strings.dart';
import 'features/language/language_injection.dart';
import 'features/language/presentation/cubit/locale_cubit/locale_cubit.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  bool _isDialogShown = false;
  @override
  void initState() {
    super.initState();

    AuthEventBus.instance.unauthorizedStream.listen((_) async {
      if (_isDialogShown) return; // Prevent showing multiple dialogs
      final ctx = navigatorKey.currentContext!;
      if (!ctx.mounted) return;

      // Ensure the current route is valid before showing the dialog
      if (routeObserver.currentRoute == null) return;

      debugPrint("current route ${routeObserver.currentRoute}");
      _isDialogShown = true;
      CustomAlert().showAlertDialog(
        context: ctx,
        onpress: () async {
          Navigator.of(ctx).pop(); // Close the dialog
          // Clear secure storage

          secureStorage.removeDeviceToken();
          secureStorage.clearAll();
          // Navigate to login screen
          navigatorKey.currentState?.pushNamedAndRemoveUntil(
            Routes.loginScreenRoute,
            (route) => false,
          );
          // Reset the dialog flag once it's closed
          _isDialogShown = false;
        },
        title: "sessionExpiredTitle".tr,
        subTitle: "sessionExpired".tr,
        btnTitle: "login",
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        ...languageBlocs,
        ...bottomNavBlocs,
        ...profileBlocs,
        ...homeBlocs,
        ...settingBlocs,
      ],
      child: BlocBuilder<LocaleCubit, LocaleState>(
        buildWhen: (previous, current) {
          return previous.locale.languageCode != current.locale.languageCode;
        },
        builder: (context, state) {
          log('LocaleCubit state: ${state.locale.languageCode}');
          return LayoutBuilder(
            builder: (context, constrants) {
              return ScreenUtilInit(
                designSize: Size(
                  constrants.maxWidth,
                  constrants.maxHeight,
                  // AppStrings.screenWidth,
                  // AppStrings.screenHeight,
                ),
                minTextAdapt: true,
                splitScreenMode: true,
                builder: (context, child) {
                  return MaterialApp(
                    title: AppStrings.appName,
                    navigatorKey: navigatorKey,
                    locale: state.locale,
                    debugShowCheckedModeBanner: false,
                    theme: getAppTheme(context),
                    themeMode: ThemeMode.light,
                    onGenerateRoute: AppRoutes.onGenerateRoute,
                    supportedLocales: AppLocalizationsSetup.supportedLocales,
                    localeResolutionCallback:
                        AppLocalizationsSetup.localeResolutionCallback,
                    localizationsDelegates:
                        AppLocalizationsSetup.localizationsDelegates,
                    navigatorObservers: <NavigatorObserver>[routeObserver],
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
