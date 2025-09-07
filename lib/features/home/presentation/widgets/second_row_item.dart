// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '/config/locale/app_localizations.dart';
import '/config/routes/app_routes.dart';
import '/core/widgets/type_writer_effect.dart';
import '/injection_container.dart';

class SecondRowItem extends StatefulWidget {
  final int index;
  final double? totalSold;
  final double? returnPercentage;
  const SecondRowItem({
    required this.index,
    this.totalSold,
    this.returnPercentage,
    super.key,
  });

  @override
  State<SecondRowItem> createState() => _SecondRowItemState();
}

class _SecondRowItemState extends State<SecondRowItem> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (widget.index == 0) {
          Navigator.pushNamed(context, Routes.monthPaymentsScreen);
        } else {
          Navigator.pushNamed(context, Routes.termReturnsScreen);
        }
      },
      child: Container(
        height: 162.h,
        width: 165.w,
        decoration: BoxDecoration(
          color: colors.whiteColor,
          borderRadius: BorderRadius.circular(15.r),
          boxShadow: [
            BoxShadow(
              color: colors.textColor.withValues(
                alpha: 0.2.h,
              ), // Use your textColor or any color
              offset: const Offset(0, 4), // Shadow position (x,y)
              blurRadius: 6, // How soft the shadow should be
              spreadRadius: 0, // How much the shadow should extend
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.0.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  //1 row
                  CircleAvatar(
                    radius: 24.r,
                    backgroundColor: colors.textColor.withValues(alpha: .1),
                    child: Image.asset(
                      (widget.index == 0)
                          ? 'assets/images/buy-icon 1.png'
                          : 'assets/images/return-product-icon 1(1).png',
                      width: 24.w,
                      height: 24.h,
                    ), //todo
                  ),
                  // Image.asset(
                  //   (widget.index == 0)
                  //       ? 'assets/images/Vector(1).png'
                  //       : 'assets/images/decrease-down-loss-icon 1(2).png',
                  //   width: 24.w,
                  //   height: 24.h,
                  // ),
                ],
              ),
              //--------
              TypeWriterEffect(
                text: (widget.index == 0)
                    ? (widget.totalSold ?? 0.0).toStringAsFixed(0)
                    : '${(widget.returnPercentage ?? 0.0).toStringAsFixed(0)} %',
              ), //todo
              TypeWriterEffect(
                text: (widget.index == 0) ? 'termSales'.tr : 'termReturns'.tr,
              ),
              //todo
            ],
          ),
        ),
      ),
    );
  }
}
