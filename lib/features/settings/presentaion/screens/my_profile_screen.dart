// ignore_for_file: empty_constructor_bodies, unused_import

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '/config/locale/app_localizations.dart';
import '/core/params/auth_params.dart';
import '/core/usecases/usecase.dart';
import '/core/utils/values/text_styles.dart';
import '/core/widgets/error_text.dart';
import '/core/widgets/gaps.dart';
import '/core/widgets/my_default_button.dart';
import '/core/widgets/tags_text_form_field.dart';
import '/features/auth/domain/entities/login_response.dart';
import '/features/home/domain/entity/user_profile_entity.dart';
import '/features/home/presentation/cubit/get_vendor_info_cubit/get_vendor_info_cubit.dart';
import '/features/home/presentation/cubit/get_vendor_info_cubit/get_vendor_info_state.dart';
import '/features/profile/presentation/cubit/edit_profile_cubit/edit_profile_cubit.dart';
import '/injection_container.dart';
import '../../../../core/widgets/profile_image.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final TextEditingController nameController = TextEditingController();
  final FocusNode nameFocus = FocusNode();
  final TextEditingController phoneController = TextEditingController();
  final FocusNode phoneFocus = FocusNode();
  final TextEditingController usernameController = TextEditingController();
  final FocusNode usernameFocus = FocusNode();

  File? profileImage;

  late User user;

  @override
  void initState() {
    try {
      user = sharedPreferences.getUser() ?? User(); // Safely assign
      usernameController.text = user.name ?? '';
    } catch (e) {
      user = User(); // Fallback to default empty user
    }
    context.read<GetVendorInfoCubit>().getVendorInfo(NoParams());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colors.backGround,
      appBar: AppBar(
        backgroundColor: colors.backGround,
        title: Text(
          'tapBarItemMyAccount'.tr,
          style: TextStyles.bold20(color: colors.textColor),
        ),
        elevation: 0,
        //leading: CustomBack(),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        child: SingleChildScrollView(
          child: BlocBuilder<GetVendorInfoCubit, GetVendorInfoState>(
            builder: (context, state) {
              if (state is GetVendorInfoLoadingState) {
                return Center(child: CircularProgressIndicator());
              } else if (state is GetVendorInfoSuccessState) {
                final result = state.resp.data as MyProfileEntity;
                nameController.text = result.name ?? '';
                phoneController.text = result.phone ?? '';
                usernameController.text = result.email ?? '';
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Gaps.vGap30,
                    // ProfileImage(
                    //   raduis: 55.5.r,
                    //   image: user.image ?? '',
                    //   userName: user.name ?? '',
                    //   updateBannerImage: (f) {
                    //     setState(() {
                    //       profileImage = f;
                    //     });
                    //   },
                    // ),
                    // Gaps.vGap18,
                    //----------name
                    Text(
                      'name'.tr,
                      style: TextStyles.bold14(color: colors.textColor),
                    ),
                    Gaps.vGap10,
                    AppTextFormField(
                      readOnly: true,
                      controller: nameController,
                      focusNode: nameFocus,
                      hintText: 'name'.tr,
                      borderColor: colors.textColor.withValues(alpha: 230),
                    ),
                    Gaps.vGap18,
                    //----------name
                    Text(
                      'phoneNumber'.tr,
                      style: TextStyles.bold14(color: colors.textColor),
                    ),
                    Gaps.vGap10,
                    AppTextFormField(
                      readOnly: true,
                      controller: phoneController,
                      focusNode: phoneFocus,
                      hintText: 'phoneNumber'.tr,
                      borderColor: colors.textColor.withValues(alpha: 230),
                    ),
                    Gaps.vGap18,
                    // user Name
                    Text(
                      'email'.tr,
                      style: TextStyles.bold14(color: colors.textColor),
                    ),
                    Gaps.vGap10,
                    AppTextFormField(
                      readOnly: true,
                      controller: usernameController,
                      focusNode: usernameFocus,
                      hintText: 'email'.tr,
                      borderColor: colors.textColor.withValues(alpha: 230),
                    ),
                    Gaps.vGap45,

                    // BlocConsumer<EditProfileCubit, EditProfileState>(
                    //   listener: (context, state) {
                    //     if (state is EditProfileLoaded) {
                    //       User updated = state.response.data as User;
                    //       Navigator.of(context).pop(true);
                    //       sharedPreferences.saveUser(updated);
                    //     } else if (state is EditProfileError) {
                    //       Constants.showSnakToast(
                    //         context: context,
                    //         message: state.msg,
                    //         type: 3,
                    //       );
                    //     }
                    //   },
                    //   builder: (context, state) {
                    //     return
                    // Column(
                    //       mainAxisSize: MainAxisSize.min,
                    //       children: [
                    //         MyDefaultButton(

                    //           width: double.infinity,

                    //           onPressed: () {
                    //             BlocProvider.of<EditProfileCubit>(
                    //               context,
                    //             ).editProfile(
                    //               AuthParams(
                    //                 name: usernameController.text,
                    //                 image: profileImage,
                    //               ),
                    //             );
                    //           },
                    //           btnText: 'saveChanges',
                    //           borderColor: colors.main,
                    //           color: colors.main,
                    //           textStyle: TextStyles.bold17(color: colors.whiteColor,),
                    //         ),
                    // if (state is EditProfileError) ...[
                    //   Gaps.vGap10,
                    //   Text(
                    //     state.msg,
                    //     style: TextStyles.bold14(color: colors.errorColor),
                    //   ),
                    // ],
                    //],),
                    Gaps.vGap30,
                    // InkWell(
                    //   onTap: () {},
                    //   child: SizedBox(
                    //     width: ScreenUtil().screenWidth,
                    //     child: Text(
                    //       'deleteAccount'.tr,
                    //       textAlign: TextAlign.center,
                    //       style: TextStyles.underlineRegular20(
                    //         color: colors.errorColor,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                  ],
                );
              } else if (state is GetVendorInfoErrorState) {
                return Center(child: Text('حدث خطا ما${state.toString()}'));
              } else {
                return SizedBox();
              }
            },
          ),
        ),
      ),
    );
  }
}
