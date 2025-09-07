import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '/config/routes/app_routes.dart';
import '/core/utils/constants.dart';
import '/core/utils/enums.dart';
import '/core/utils/values/text_styles.dart';
import '/core/widgets/app_divider.dart';
import '/core/widgets/gaps.dart';
import '/features/auth/domain/entities/login_response.dart';
import '/features/auth/presentation/cubit/auto_login/auto_login_cubit.dart';
import '/features/settings/domain/entity/sales_recipe_entity.dart';
import '/injection_container.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  List<SalesRecipeEntity> salesRecipeList = [
    SalesRecipeEntity(
      recipeNumber: 123006,
      recipeStatus: 'جديدة',
      recipeDate: '20/5/2024',
      recipeTime: 'am\t010:00',
      products: [
        Book(
          bookName: 'المعاصر',
          bookImage: 'assets/images/book_image1.png',
          qantity: 5,
        ),
      ],
    ),
    SalesRecipeEntity(
      recipeNumber: 123456,
      recipeStatus: 'جديدة',
      recipeDate: '19/5/2025',
      recipeTime: 'pm\t05:20',
      products: [
        Book(
          bookName: 'المعاصر',
          bookImage: 'assets/images/book_image1.png',
          qantity: 5,
        ),
      ],
    ),
    SalesRecipeEntity(
      recipeNumber: 789452,
      recipeStatus: 'مقبولة',
      recipeDate: '19/5/2025',
      recipeTime: 'pm\t03:23',
      products: [
        Book(
          bookName: 'المعاصر',
          bookImage: 'assets/images/book_image1.png',
          qantity: 25,
        ),
        Book(
          bookName: 'الشامل',
          bookImage: 'assets/images/book_image1.png',
          qantity: 15,
        ),
      ],
    ),
  ];
  late User user;
  @override
  void initState() {
    // user = sharedPreferences.getUser() ?? User();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: EdgeInsets.all(30.0.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('الاعدادات', style: TextStyles.bold18()),
              Gaps.vGap30,
              TextButton(
                child: Text(
                  'حسابي',
                  style: TextStyles.semiBold17(color: colors.textColor),
                ),
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    Routes.editProfileScreenRoute,
                  ).then((value) {
                    if (value == true) {
                      // user = sharedPreferences.getUser() ?? User();
                      // setState(() {});
                    }
                  });
                },
              ),
              Gaps.vGap16,
              AppDivider(
                height: 1,
                width: double.infinity,
                color: colors.textColor.withValues(alpha: 200),
              ),
              Gaps.vGap16,
              TextButton(
                child: Text(
                  'استلامات البيع',
                  style: TextStyles.semiBold17(color: colors.textColor),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, Routes.salesReceipts);
                },
              ),
              Gaps.vGap16,
              AppDivider(
                height: 1,
                width: double.infinity,
                color: colors.textColor.withValues(alpha: 200),
              ),
              Gaps.vGap16,
              TextButton(
                child: Text(
                  'استلامات المرتجع',
                  style: TextStyles.semiBold17(color: colors.textColor),
                ),
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    Routes.returnReceiptsScreen,
                    arguments: salesRecipeList,
                  );
                },
              ),
              Gaps.vGap16,
              AppDivider(
                height: 1,
                width: double.infinity,
                color: colors.textColor.withValues(alpha: 200),
              ),
              Gaps.vGap16,
              TextButton(
                child: Text(
                  'تغير كلمة المرور',
                  style: TextStyles.semiBold17(color: colors.textColor),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, Routes.changePasswordRoute);
                },
              ),
              Gaps.vGap16,
              AppDivider(
                height: 1,
                width: double.infinity,
                color: colors.textColor.withValues(alpha: 200),
              ),
              Gaps.vGap16,
              TextButton(
                child: Text(
                  'تواصل معنا',
                  style: TextStyles.semiBold17(color: colors.textColor),
                ),
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    Routes.contactUsFirstScreenRoute,
                  );
                },
              ),
              Gaps.vGap16,
              AppDivider(
                height: 1,
                width: double.infinity,
                color: colors.textColor.withValues(alpha: 200),
              ),
              Gaps.vGap16,
              TextButton(
                child: Text('تسجيل الخروج', style: TextStyles.semiBold17()),
                onPressed: () {
                  Constants.showLoading(context);
                  Future.delayed(const Duration(seconds: 2), () {
                    if (context.mounted) {
                      Constants.hideLoading(context);
                      BlocProvider.of<AutoLoginCubit>(
                        context,
                      ).saveUserCycle(type: UserCycle.login);
                      BlocProvider.of<AutoLoginCubit>(
                        context,
                      ).saveUserType(type: UserType.pending);
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        Routes.loginScreenRoute,
                        (route) => false,
                      );
                    }
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
