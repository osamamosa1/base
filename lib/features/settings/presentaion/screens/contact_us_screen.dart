import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '/config/locale/app_localizations.dart';
import '/core/params/contact_us_param.dart';
import '/core/utils/constants.dart';
import '/core/utils/values/text_styles.dart';
import '/core/widgets/gaps.dart';
import '/core/widgets/my_default_button.dart';
import '/core/widgets/tags_text_form_field.dart';
import '/features/settings/presentaion/cubit/contact_us_cubit/contact_us_cubit.dart';
import '/injection_container.dart';

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  final TextEditingController adressController = TextEditingController();
  final TextEditingController textController = TextEditingController();
  final FocusNode adressFocusNode = FocusNode();
  final FocusNode textFocusNode = FocusNode();
  bool isLoading = true;
  @override
  void initState() {
    Future.delayed(Duration(milliseconds: 700), () {
      setState(() {
        isLoading = false;
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    bool isRtl = AppLocalizations.of(context)!.isArLocale;
    return Scaffold(
      backgroundColor: colors.backGround,
      appBar: AppBar(
        title: Container(
          width: ScreenUtil().screenWidth,
          alignment: isRtl ? Alignment.centerRight : Alignment.centerRight,
          child: Text('contact_us'.tr),
        ),
        elevation: 0,
      ),
      body: (isLoading)
          ? Center(child: CircularProgressIndicator())
          : BlocConsumer<ContactUsCubit, ContactUsState>(
              listener: (context, state) {
                if (state is ContactUsSuccess) {
                  Navigator.pop(context);
                  Navigator.pop(context);
                  Constants.showSnakToast(
                    context: context,
                    message: state.resp.message,
                    type: 1,
                  );
                }
                if (state is ContactUsError) {
                  Constants.showSnakToast(
                    context: context,
                    message: state.errorMessage.toString(),
                    type: 3,
                  );
                }
              },
              builder: (context, state) {
                return SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 25.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 40.0.w),
                          child: Image.asset('assets/images/Group 92.jpg'),
                        ),
                        Gaps.vGap20,
                        Text('address'.tr, style: TextStyles.bold14()),
                        Gaps.vGap10,
                        AppTextFormField(
                          controller: adressController,
                          focusNode: adressFocusNode,
                          hintText: 'select_address'.tr,
                          borderColor: colors.textColor,
                        ),
                        Gaps.vGap20,
                        Text('message'.tr, style: TextStyles.bold14()),
                        Gaps.vGap10,
                        AppTextFormField(
                          controller: textController,
                          focusNode: textFocusNode,
                          hintText: 'شارك آرائك او اطلب المساعدة',
                          maxLines: 5,
                        ),
                        Gaps.vGap20,
                        (state is ContactUsLoading)
                            ? Center(child: CircularProgressIndicator())
                            : MyDefaultButton(
                                onPressed: () {
                                  BlocProvider.of<ContactUsCubit>(
                                    context,
                                  ).contactUsMethod(
                                    ContactUsParam(
                                      title: adressController.text,
                                      message: textController.text,
                                    ),
                                  );
                                },
                                btnText: 'saveChanges',
                                textColor: colors.backGround,
                                borderColor: colors.main,
                                color: colors.main,
                                textStyle: TextStyles.bold17(
                                  color: colors.whiteColor,
                                ),
                              ),
                        // Gaps.vGap16,
                        // Row(
                        //   children: [
                        //     const Expanded(
                        //         child: Divider(
                        //       thickness: 1,
                        //       color: Color(0xffC4C4C4),
                        //     )),
                        //     Gaps.hGap4,
                        //     Text(
                        //       'or'.tr,
                        //       style: TextStyles.regular14(color: const Color(0xffC4C4C4)),
                        //     ),
                        //     Gaps.hGap4,
                        //     const Expanded(
                        //         child: Divider(thickness: 1, color: Color(0xffC4C4C4))),
                        //   ],
                        // ),
                        // Gaps.vGap16,
                        // MyDefaultButton(
                        //   onPressed: () {
                        //     onLaunch(//todo
                        //     context: context,
                        //     url: '+201554534204',
                        //     platformName: 'Phone Call'
                        //   );
                        //   },
                        //   btnText: 'contact_us',
                        //   svgAsset: SvgAssets.headphone,
                        //   textColor: colors.backGround,
                        //   borderColor: colors.main,
                        //             color: colors.main,
                        //             textStyle: TextStyles.bold17(color: colors.whiteColor,),
                        // ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
