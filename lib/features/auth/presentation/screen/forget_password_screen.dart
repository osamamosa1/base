import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '/config/locale/app_localizations.dart';
import '/config/routes/app_routes.dart';
import '/core/widgets/back_button.dart';
import '/core/widgets/my_default_button.dart';
import '../../../../core/utils/validator.dart';
import '../../../../core/utils/values/img_manager.dart';
import '../../../../core/utils/values/text_styles.dart';
import '../../../../core/widgets/gaps.dart';
import '../../../../core/widgets/tags_text_form_field.dart';
import '../../../../injection_container.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final TextEditingController phoneController = TextEditingController();
  final FocusNode phoneFocus = FocusNode();
  final GlobalKey<FormState> _formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    bool isArabic = AppLocalizations.of(context)!.isArLocale;
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 28.w),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Gaps.vGap40,
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Gaps.vGap5,
                    Align(
                      alignment:
                          isArabic ? Alignment.topRight : Alignment.topLeft,
                      child: const CustomBackButton(),
                    ),
                  ],
                ),
                Gaps.vGap20,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30.w),
                  child: Image.asset(
                    height: 200.h,
                    width: 200.w,
                    ImageAssets.forgetImageScreen,
                  ),
                ),
                Gaps.vGap50,
                Text(
                  'recoverYourPassword'.tr,
                  textAlign: TextAlign.center,
                  style: TextStyles.bold20(color: colors.textColor),
                ),
                Gaps.vGap30,
                AppTextFormField(
                  backgroundColor: colors.backGround,
                  controller: phoneController,
                  focusNode: phoneFocus,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.done,
                  isPhone: false,
                  validatorType: ValidatorType.phone,
                  hintText: 'phone_number'.tr,
                  borderColor: colors.textColor,
                ),
                Gaps.vGap22,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 52.w),
                  child: MyDefaultButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        _formKey.currentState!.save();
                        Navigator.pushNamed(context, Routes.otpAuthRoute);
                      }
                    },
                    btnText: 'recoverLink',
                    borderColor: colors.textColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
