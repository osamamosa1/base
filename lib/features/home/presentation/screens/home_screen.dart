import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '/config/locale/app_localizations.dart';
import '/config/routes/app_routes.dart';
import '/core/services/local_database/database_helper.dart';
import '/core/usecases/usecase.dart';
import '/core/utils/values/assets.dart';
import '/core/utils/values/text_styles.dart';
import '/core/widgets/custom_alert.dart';
import '/core/widgets/gaps.dart';
import '/features/home/domain/entity/user_profile_entity.dart';
import '/features/home/presentation/cubit/get_vendor_info_cubit/get_vendor_info_cubit.dart';
import '/features/home/presentation/cubit/get_vendor_info_cubit/get_vendor_info_state.dart';
import '/features/home/presentation/cubit/home_cubit/home_cubit_cubit.dart';
import '/features/home/presentation/widgets/first_row_item.dart';
import '/features/home/presentation/widgets/second_row_item.dart';
import '/injection_container.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    context.read<HomeCubit>().getTermsSalesReturns(NoParams());
    context.read<GetVendorInfoCubit>().getVendorInfo(NoParams());
    // getlist();
    super.initState();
  }

  getlist() async {
    final List<Map<String, dynamic>> list = await DBHelper.getList();
    if (list.isNotEmpty) {
      if (mounted) {
        CustomAlert().showAlertDialog(
          isDismissible: false,
          context: context,
          image: ImgAssets.cancelIcon,
          color: colors.main,
          title: 'warningTitle'.tr,
          subTitle: 'pendingRequestsWarning'.tr,
          btnTitle: 'add',
          onpress: () {
            Navigator.of(context).pop();
            Navigator.pushNamed(context, Routes.offlineListRoute);
          },
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        /// Background bubble (extends behind status bar)
        Positioned(
          top: -135.h,
          left: -80.h,
          right: 230.h,
          child: Transform.rotate(
            angle: 160.87 * (pi / 180),
            child: ClipOval(
              child: Image.asset(
                'assets/images/bubble 3.png',
                width: 320.w,
                height: 250.h,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),

        /// Main content (protected by SafeArea)
        SafeArea(
          child: Padding(
            padding: EdgeInsets.all(15.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BlocBuilder<GetVendorInfoCubit, GetVendorInfoState>(
                  builder: (context, state) {
                    if (state is GetVendorInfoLoadingState) {
                      return buildVendorInfoShimmer();
                    }
                    if (state is GetVendorInfoSuccessState) {
                      final vendorInfo = state.resp.data as MyProfileEntity;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            vendorInfo.businessName ??
                                '', //todo need city in response
                            style: TextStyle(
                              color: colors.textColor.withValues(alpha: 0.5),
                            ),
                          ),
                          Gaps.vGap5,
                          Text(
                            vendorInfo.name ?? '',
                            style: TextStyles.bold18(),
                          ),
                          Gaps.vGap5,
                          Text(
                            "${vendorInfo.city ?? ''} - ${vendorInfo.address ?? ''}", //todo need city in response
                            style: TextStyle(
                              color: colors.textColor.withValues(alpha: 0.5),
                            ),
                          ),
                        ],
                      );
                    } else if (state is GetVendorInfoErrorState) {
                      return Text(
                        state.errorMessage.toString(),
                        textAlign: TextAlign.center,
                        style: TextStyles.regular12(color: colors.errorColor),
                      );
                    } else {
                      return SizedBox();
                    }
                  },
                ),
                Gaps.vGap78,
                //-------------first row fatora----------------------------
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: List.generate(
                    2,
                    (index) => FirstRowItem(index: index),
                  ),
                ),
                Gaps.vGap20,
                //-------------------second row -----------
                BlocBuilder<HomeCubit, HomeState>(
                  builder: (context, state) {
                    if (state is HomeLoadingState) {
                      return Shimmer.fromColors(
                        baseColor: Colors.grey.shade300, // light grey base
                        highlightColor:
                            Colors.grey.shade100, // brighter shimmer
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(child: _buildShimmerBox()),
                            Gaps.hGap16,
                            Expanded(child: _buildShimmerBox()),
                          ],
                        ),
                      );
                    } else if (state is HomeSuccessState) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: List.generate(
                          2,
                          (index) => SecondRowItem(
                            index: index,
                            totalSold: state.termsSalesReturnsEntity.totalSold,
                            returnPercentage:
                                state
                                    .termsSalesReturnsEntity
                                    .returnPercentage ??
                                0,
                          ),
                        ),
                      );
                    } else if (state is HomeErrorState) {
                      return Text(
                        state.errorMessage.toString(),
                        textAlign: TextAlign.center,
                        style: TextStyles.regular12(color: colors.errorColor),
                      );
                    } else {
                      return SizedBox();
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildShimmerBox() {
    return Container(
      height: 162.h,
      width: 165.w, // Adjust width as needed
      decoration: BoxDecoration(
        color: colors.textColor.withValues(alpha: 100),
        borderRadius: BorderRadius.circular(15.r),
      ),
    );
  }

  Widget buildVendorInfoShimmer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Row(
        children: [
          Container(
            width: 50.r,
            height: 50.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
          ),
          Gaps.hGap10,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(width: 120.w, height: 18.h, color: Colors.white),
              SizedBox(height: 5.h),
              Container(width: 90.w, height: 14.h, color: Colors.white),
            ],
          ),
        ],
      ),
    );
  }
}
