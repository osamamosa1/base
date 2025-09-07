// ignore_for_file: unused_local_variable

import 'package:badges/badges.dart' as badges;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '/config/locale/app_localizations.dart';
import '/core/utils/enums.dart';
import '/features/auth/presentation/cubit/auto_login/auto_login_cubit.dart';
import '../../../../core/utils/values/text_styles.dart';
import '../../../../injection_container.dart';
import '../cubit/bottom_nav_bar_cubit/bottom_nav_bar_cubit.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final PageStorageBucket bucket = PageStorageBucket();
  UserType? userType;

  @override
  void initState() {
    getUser();
    super.initState();
  }

  // _onWillPop(didPop) async {
  //   if (!didPop) {
  //     var state = BlocProvider.of<BottomNavBarCubit>(context).state;
  //     if (state.index != 0) {
  //       context.read<BottomNavBarCubit>().changeCurrentScreen(index: 0);
  //     } else {
  //       await showAppDialog(context: context, child: const ExitAppDialog());
  //     }
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    bool isArabic = AppLocalizations.of(context)!.isArLocale;
    int curIndex = context.read<BottomNavBarCubit>().currentIndex;
    List<String> selectedImages = [
      'assets/images/home_updated.png',
      'assets/images/cart_colored.png',
      'assets/images/user_updated.png',
    ];
    List<String> unSelectedImages = [
      'assets/images/home.png',
      'assets/images/cart.png',
      'assets/images/user.png',
    ];
    return BlocConsumer<BottomNavBarCubit, BottomNavBarState>(
      listenWhen: (pre, current) => pre.index != current.index,
      listener: (context, state) {},
      builder: (context, state) {
        return Container(
          color: colors.backGround,
          child: PopScope(
            canPop: false,
            child: Scaffold(
              extendBodyBehindAppBar: true,
              bottomNavigationBar: Container(
                height: 66.r,
                decoration: BoxDecoration(color: colors.main),
                child: BottomAppBar(
                  padding: EdgeInsets.zero,
                  child: BottomNavigationBar(
                    currentIndex: state.index,
                    backgroundColor: colors.whiteColor,
                    selectedItemColor: colors.main,
                    unselectedItemColor: colors.textColor,
                    selectedIconTheme: IconThemeData(
                      color: colors.main,
                    ),
                    selectedLabelStyle: TextStyles.medium14(),
                    unselectedLabelStyle: TextStyles.medium14(),
                    iconSize: 24.r,
                    onTap: (index) => context
                        .read<BottomNavBarCubit>()
                        .changeCurrentScreen(index: index),
                    items: [
                      BottomNavigationBarItem(
                        icon: (state.index == 0)
                            ? Image.asset(
                                selectedImages[0],
                                height: 24.h,
                                width: 24.w,
                              )
                            : Image.asset(
                                unSelectedImages[0],
                                height: 24.h,
                                width: 24.w,
                              ),
                        label: '',
                      ),
                      BottomNavigationBarItem(
                        icon: (state.index == 1)
                            ? Image.asset(
                                selectedImages[1],
                                height: 24.h,
                                width: 24.w,
                              )
                            : Image.asset(
                                unSelectedImages[1],
                                height: 24.h,
                                width: 24.w,
                              ),
                        label: '',
                      ),
                      BottomNavigationBarItem(
                        icon: (state.index == 2)
                            ? Image.asset(
                                selectedImages[2],
                                height: 24.h,
                                width: 24.w,
                              )
                            : Image.asset(
                                unSelectedImages[2],
                                height: 24.h,
                                width: 24.w,
                              ),
                        label: '',
                      ),
                    ],
                  ),
                ),
              ),
              body: context.read<BottomNavBarCubit>().screens[state.index],
            ),
          ),
        );
      },
    );
  }

  Widget notificationBadge({
    required String iconSvg,
    required int unreadCounter,
  }) {
    return badges.Badge(
      position: badges.BadgePosition.topStart(top: -6, start: -4),
      showBadge: true,
      ignorePointer: false,
      badgeContent: Text(
        unreadCounter > 99 ? '99+' : unreadCounter.toString(),
        style: TextStyles.medium10(color: colors.backGround),
      ),
      badgeAnimation: const badges.BadgeAnimation.rotation(
        animationDuration: Duration(seconds: 1),
        colorChangeAnimationDuration: Duration(seconds: 1),
        loopAnimation: false,
        curve: Curves.fastOutSlowIn,
        colorChangeAnimationCurve: Curves.easeInCubic,
      ),
      badgeStyle: badges.BadgeStyle(
        elevation: 0,
        padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 3.h),
        shape: badges.BadgeShape.circle,
        badgeColor: colors.errorColor,
      ),
      child: SvgPicture.asset(iconSvg),
    );
  }

  getUser() async {
    userType = await BlocProvider.of<AutoLoginCubit>(context).getUserType();
    setState(() {});
  }
}
