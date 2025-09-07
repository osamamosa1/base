import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '/config/routes/app_routes.dart';
import '/core/utils/enums.dart';
import '/core/widgets/diff_img.dart';
import '/features/auth/domain/entities/ads_entity.dart';
import '/features/auth/presentation/cubit/auto_login/auto_login_cubit.dart';
import '/injection_container.dart';

class OnBoardingScreen extends StatefulWidget {
  final List<AdEntity> ads;
  const OnBoardingScreen({super.key, required this.ads});

  @override
  OnBoardingScreenState createState() => OnBoardingScreenState();
}

class OnBoardingScreenState extends State<OnBoardingScreen> {
  int _currentIndex = 0;
  final PageController _controller = PageController();
  final ValueNotifier<int> _pageIndexNotifier = ValueNotifier<int>(0);

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // أو colors.backGround لو متوفرة
      body: BlocListener<AutoLoginCubit, AutoLoginState>(
        listener: (context, state) {
          state is AutoLoginUserCycleState ? _goNext(state.userCycle) : () {};
        },
        child: SafeArea(
          child: Stack(
            children: [
              PageView.builder(
                controller: _controller,
                itemCount: widget.ads.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                    _pageIndexNotifier.value = index;
                  });
                },
                itemBuilder: (context, index) {
                  return DiffImage(
                    image: widget.ads[index].photo ?? '',
                    width: double.infinity,
                    height: double.infinity,
                    fitType: BoxFit.cover,
                  );
                },
              ),
              Positioned(
                top: 20.h,
                right: 20.w,
                child: TextButton(
                  onPressed: getUserCycle,
                  child: Container(
                    width: 100.w,
                    height: 40.h,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: colors.main,
                      borderRadius: BorderRadius.circular(8.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 4.r,
                          offset: Offset(0, 2.h),
                        ),
                      ],
                    ),
                    child: Text(
                      'تخطي',
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: colors.whiteColor,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 20.h,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    widget.ads.length,
                    (index) => Container(
                      margin: EdgeInsets.symmetric(horizontal: 4.w),
                      width: _currentIndex == index ? 20.w : 12.w,
                      height: 8.h,
                      decoration: BoxDecoration(
                        color: _currentIndex == index
                            ? colors.main
                            : colors.textColor,
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  getUserCycle() async {
    context.read<AutoLoginCubit>().getUserCycle();
  }

  _goNext(UserCycle userCycle) {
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
