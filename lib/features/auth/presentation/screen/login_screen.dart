import 'dart:developer' as developer;
import 'dart:math';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '/config/locale/app_localizations.dart';
import '/core/params/auth_params.dart';
import '/core/utils/constants.dart';
import '/core/utils/enums.dart';
import '/core/widgets/custom_alert.dart';
import '/core/widgets/gaps.dart';
import '/core/widgets/loading_view.dart';
import '/core/widgets/my_default_button.dart';
import '/features/auth/presentation/cubit/auto_login/auto_login_cubit.dart';
import '/features/auth/presentation/cubit/login/login_cubit.dart';
import '/features/tabbar/presentation/cubit/bottom_nav_bar_cubit/bottom_nav_bar_cubit.dart';
import '../../../../config/routes/app_routes.dart';
import '../../../../core/utils/validator.dart';
import '../../../../core/utils/values/text_styles.dart';
import '../../../../core/widgets/tags_text_form_field.dart';
import '../../../../injection_container.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  LoginScreenState createState() => LoginScreenState();
}

class LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey();
  final FocusNode emailFocus = FocusNode();
  final FocusNode passwordFocus = FocusNode();
  String firebaseToken = '';

  UserType? userType;
  @override
  void initState() {
    BlocProvider.of<AutoLoginCubit>(
      context,
    ).saveUserCycle(type: UserCycle.login);
    BlocProvider.of<AutoLoginCubit>(
      context,
    ).saveUserType(type: UserType.pending);
    BlocProvider.of<AutoLoginCubit>(context).getUserType();
    userType = BlocProvider.of<AutoLoginCubit>(context).userType;
    readLocal();
    super.initState();
  }

  void readLocal() {
    FirebaseMessaging.instance
        .getToken()
        .then((token) {
          debugPrint('token $token');
          firebaseToken = token!;
        })
        .catchError((onError) {
          Constants.showSnakToast(
            // ignore: use_build_context_synchronously
            context: context,
            type: 3,
            message: onError.toString(),
          );
        });
  }

  bool isSecured = true;
  bool isCheck = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => unFocus(),
      child: Scaffold(
        backgroundColor: colors.backGround,
        body: Stack(
          children: [
            Positioned(
              top: 50.h,
              left: 310.w,
              //right: 230.h,
              child: Transform.rotate(
                angle: -1 * (pi / 180),
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/bubble 3.png',
                    width: 243.w,
                    height: 220.h,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            Form(
              key: _formKey,
              child: SafeArea(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 30.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Gaps.vGap100,
                        Center(
                          child: Text(
                            'login_welcome'.tr,
                            style: TextStyles.semiBold20(
                              color: colors.main,
                            ).copyWith(height: 35 / 20),
                          ),
                        ),
                        Center(
                          child: Text(
                            'enterYourDataToLogin'.tr,
                            style: TextStyles.regular20(),
                          ),
                        ),
                        Gaps.vGap60,
                        Text(
                          'username'.tr,
                          style: TextStyles.semiBold18(color: colors.textColor),
                        ),
                        Gaps.vGap10,
                        AppTextFormField(
                          borderColor: colors.textColor.withValues(alpha: 240),
                          backgroundColor: Color(0xffF2F2F2),
                          controller: emailController,
                          focusNode: emailFocus,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          isPhone: false,
                          validatorType: ValidatorType.email,
                          hintText: 'username'.tr,
                        ),
                        Gaps.vGap30,
                        Text(
                          'password'.tr,
                          style: TextStyles.semiBold18(color: colors.textColor),
                        ),
                        Gaps.vGap10,
                        AppTextFormField(
                          borderColor: colors.textColor.withValues(alpha: 240),
                          backgroundColor: Color(0xffF2F2F2),
                          controller: passwordController,
                          focusNode: passwordFocus,
                          hintText: 'password'.tr,
                          obscureText: isSecured,
                          textInputAction: TextInputAction.done,
                          validatorType: ValidatorType.password,
                          suffixIcon: isSecured == true
                              ? IconButton(
                                  onPressed: () {
                                    setState(() {
                                      isSecured = !isSecured;
                                    });
                                  },
                                  icon: Icon(Icons.visibility),
                                )
                              : IconButton(
                                  onPressed: () {
                                    setState(() {
                                      isSecured = !isSecured;
                                    });
                                  },
                                  icon: Icon(Icons.visibility_off),
                                ),
                        ),
                        Gaps.vGap60,
                        BlocConsumer<LoginCubit, LoginState>(
                          listener: (context, state) {
                            if (state is LoginSuccessState) {
                              //  log(state.resp.result?.token ?? '');
                              BlocProvider.of<BottomNavBarCubit>(
                                context,
                              ).changeCurrentScreen(index: 0);
                              BlocProvider.of<AutoLoginCubit>(
                                context,
                              ).saveUserCycle(type: UserCycle.auth);
                              BlocProvider.of<AutoLoginCubit>(
                                context,
                              ).saveUserType(type: UserType.approved);
                              Navigator.pushNamedAndRemoveUntil(
                                context,
                                Routes.mainPageRoute,
                                (Route route) => false,
                              );
                            }
                            if (state is LoginErrorState) {
                              if (state.errorMessage ==
                                      "هذا العميل غير موجود" ||
                                  state.errorMessage ==
                                      "This user is not found") {
                                CustomAlert().showAlertDialog(
                                  context: context,
                                  onpress: () {
                                    // Navigator.pushNamed(
                                    //   context,
                                    //   Routes.otpAuthRoute,
                                    //   arguments: AuthParam(phoneController.text,
                                    //       selcCountry.phoneCode, ""),
                                    // );
                                  },
                                  title: state.errorMessage,
                                  subTitle: "create_account".tr,
                                  btnTitle: 'confirm',
                                  isDismissible: true,
                                  color: colors.textColor,
                                );
                              } else {
                                Constants.showSnakToast(
                                  context: context,
                                  type: 3,
                                  message: state.errorMessage,
                                );
                              }

                              developer.log(userType!.name);
                            }
                          },
                          builder: (context, state) {
                            return Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                (state is LoginLoadingState)
                                    ? LoadingView(bgColor: colors.main)
                                    : MyDefaultButton(
                                        color: colors.main,
                                        borderColor: colors.main,
                                        onPressed: () =>
                                            onLoginPressed(context),
                                        btnText: 'login',
                                      ),
                                if (state is LoginErrorState) ...[
                                  Gaps.vGap10,
                                  Text(
                                    state.errorMessage,
                                    style: TextStyles.regular14(
                                      color: colors.errorColor,
                                    ),
                                  ),
                                ],
                              ],
                            );
                          },
                        ),
                        Gaps.vGap40,
                        Center(
                          child: InkWell(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                Routes.forgetPasswordScreenRoute,
                              );
                            },
                            child: Text(
                              'forgetPassword'.tr,
                              style: TextStyles.semiBold14(
                                color: colors.textColor,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  onLoginPressed(BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      try {
        login(emailController.text, passwordController.text);
      } on PlatformException catch (e) {
        debugPrint(e.toString());
        unFocus();
        Future.delayed(Duration.zero, () {
          if (!context.mounted) return;
          Constants.showSnakToast(
            type: 2,
            context: context,
            message: 'invalidEmailText'.tr,
          );
        });
      }
    }
  }

  login(String email, String password) {
    BlocProvider.of<LoginCubit>(context).fLoginPhone(
      params: AuthParams(
        email: emailController.text,
        password: passwordController.text,
        token: firebaseToken,
      ),
    );
  }

  unFocus() {
    emailFocus.unfocus();
    passwordFocus.unfocus();
  }
}
