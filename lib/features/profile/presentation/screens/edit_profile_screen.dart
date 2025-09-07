// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// import '/config/locale/app_localizations.dart';
// import '/config/routes/app_routes.dart';
// import '/core/params/auth_params.dart';
// import '/core/utils/constants.dart';
// import '/core/utils/values/text_styles.dart';
// import '/core/widgets/gaps.dart';
// import '/core/widgets/my_default_button.dart';
// import '/core/widgets/tags_text_form_field.dart';
// import '/features/auth/domain/entities/login_response.dart';
// import '/features/auth/presentation/widgets/custom_back_icon.dart';
// import '/features/profile/presentation/cubit/edit_profile_cubit/edit_profile_cubit.dart';
// import '/injection_container.dart';
// import '../../../../core/widgets/profile_image.dart';

// class EditProfileScreen extends StatefulWidget {
//   const EditProfileScreen({super.key});

//   @override
//   State<EditProfileScreen> createState() => _EditProfileScreenState();
// }

// class _EditProfileScreenState extends State<EditProfileScreen> {
//   final TextEditingController usernameController = TextEditingController();
//   final FocusNode usernameFocus = FocusNode();

//   File? profileImage;

//   late User user;

//   @override
//   void initState() {
//     user = sharedPreferences.getUser() ?? User();
//     usernameController.text = user.name ?? '';

//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         backgroundColor: colors.backGround,
//         appBar: AppBar(
//           backgroundColor: colors.backGround,
//           title: Text(
//             'editMyProfile'.tr,
//             style: TextStyles.bold20(color: colors.textColor),
//           ),
//           elevation: 0,
//           leading: CustomBack(),
//         ),
//         body: Padding(
//           padding: EdgeInsets.all(16.r),
//           child: SingleChildScrollView(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Gaps.vGap78,
//                 Center(
//                   child: ProfileImage(
//                     image: user.image ?? '',
//                     userName: user.name ?? '',
//                     updateBannerImage: (f) {
//                       setState(() {
//                         profileImage = f;
//                       });
//                     },
//                   ),
//                 ),
//                 Gaps.vGap45,
//                 Text(
//                   'name'.tr,
//                   style: TextStyles.bold14(color: colors.textColor),
//                 ),
//                 Gaps.vGap10,
//                 AppTextFormField(
//                   controller: usernameController,
//                   focusNode: usernameFocus,
//                   hintText: 'name'.tr,
//                   borderColor: colors.review,
//                 ),
//                 Gaps.vGap30,
//                 Gaps.vGap50,
//                 BlocConsumer<EditProfileCubit, EditProfileState>(
//                   listener: (context, state) {
//                     if (state is EditProfileLoaded) {
//                       User updated = state.response.data as User;
//                       Navigator.of(context).pop(true);
//                       sharedPreferences.saveUser(updated);
//                     } else if (state is EditProfileError) {
//                       Constants.showSnakToast(
//                         context: context,
//                         message: state.msg,
//                         type: 3,
//                       );
//                     }
//                   },
//                   builder: (context, state) {
//                     return Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Padding(
//                           padding: EdgeInsets.symmetric(horizontal: 60.w),
//                           child:
//                               (state is EditProfileIsLoading)
//                                   ? Center(
//                                     child: CircularProgressIndicator(
//                                       color: colors.textColor,
//                                     ),
//                                   )
//                                   : MyDefaultButton(
//                                     onPressed: () {
//                                       BlocProvider.of<EditProfileCubit>(
//                                         context,
//                                       ).editProfile(
//                                         AuthParams(
//                                           name: usernameController.text,
//                                           image: profileImage,
//                                         ),
//                                       );
//                                     },
//                                     btnText: 'saveChanges',
//                                     borderColor: colors.main,
//                                     color: colors.main,
//                                     textStyle: TextStyles.bold17(),
//                                   ),
//                         ),
//                         if (state is EditProfileError) ...[
//                           Gaps.vGap10,
//                           Text(
//                             state.msg,
//                             style: TextStyles.bold14(color: colors.errorColor),
//                           ),
//                         ],
//                       ],
//                     );
//                   },
//                 ),
//                 Gaps.vGap30,
//                 InkWell(
//                   onTap: () {
//                     Navigator.pushNamed(context, Routes.changePasswordRoute);
//                   },
//                   child: SizedBox(
//                     width: ScreenUtil().screenWidth,
//                     child: Text(
//                       'changePassword'.tr,
//                       textAlign: TextAlign.center,
//                       style: TextStyles.underlineRegular20(),
//                     ),
//                   ),
//                 ),
//                 Gaps.vGap30,
//                 InkWell(
//                   onTap: () {},
//                   child: SizedBox(
//                     width: ScreenUtil().screenWidth,
//                     child: Text(
//                       'deleteAccount'.tr,
//                       textAlign: TextAlign.center,
//                       style: TextStyles.underlineRegular20(
//                         color: colors.errorColor,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
