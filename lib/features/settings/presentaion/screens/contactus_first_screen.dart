import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '/config/locale/app_localizations.dart';
import '/config/routes/app_routes.dart';
import '/core/utils/values/luanche_url_method.dart';
import '/core/widgets/gaps.dart';
import '/features/settings/presentaion/cubit/get_support_phone_cubit/get_support_phone_cubit.dart';
import '/injection_container.dart';

class ContactUsFirstScreen extends StatefulWidget {
  const ContactUsFirstScreen({super.key});

  @override
  State<ContactUsFirstScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsFirstScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(title: Text('contact_us'.tr)),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.0.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/undraw_contact_us_re_4qqt 1.png'),
            Gaps.vGap60,
            BlocProvider(
              create: (context) =>
                  ServiceLocator.instance<SupportPhoneCubit>()..getData(),
              child: BlocBuilder<SupportPhoneCubit, SupportPhoneState>(
                builder: (context, state) {
                  return (state is SupportPhoneLoadingState)
                      ? const Center(child: CircularProgressIndicator())
                      : (state is SupportPhoneSuccessState)
                      ? InkWell(
                          onTap: () {
                            onLaunch(
                              context: context,
                              url: state.resp.value ?? '',
                              platformName: 'Phone Call',
                            );
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 15.w),
                            decoration: BoxDecoration(
                              color: colors.whiteColor,
                              borderRadius: BorderRadius.circular(15.r),
                              boxShadow: [
                                BoxShadow(
                                  color: colors.textColor.withValues(
                                    alpha: 100,
                                  ),
                                  blurRadius: .5.r,
                                  //offset: Offset(0,4),
                                ),
                              ],
                            ),
                            height: 60.h,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('اتصل بنا'),
                                Image.asset('assets/images/Object.png'),
                              ],
                            ),
                          ),
                        )
                      : SizedBox();
                },
              ),
            ),
            Gaps.vGap30,
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, Routes.contactUsRoute);
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                decoration: BoxDecoration(
                  color: colors.whiteColor,
                  borderRadius: BorderRadius.circular(15.r),
                  boxShadow: [
                    BoxShadow(
                      color: colors.textColor.withValues(alpha: 100),
                      blurRadius: 1.r,
                      //offset: Offset(0,4),
                    ),
                  ],
                ),
                height: 60.h,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(' اترك رسالتك'),
                    Image.asset('assets/images/Object(1).png'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
