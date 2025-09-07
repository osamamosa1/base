// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '/config/locale/app_localizations.dart';
import '/config/routes/app_routes.dart';
import '/core/widgets/type_writer_effect.dart';
import '/injection_container.dart';

class FirstRowItem extends StatefulWidget {
  int index;
  FirstRowItem({required this.index, super.key});

  @override
  State<FirstRowItem> createState() => _FirstRowItemState();
}

class _FirstRowItemState extends State<FirstRowItem> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (widget.index == 0) {
          Navigator.pushNamed(context, Routes.addSaleProcessRoute);
        } else {
          Navigator.pushNamed(context, Routes.addReturnProcessScreen);
        }
      },
      child: Container(
        height: 122.h,
        width: 165.w,
        decoration: BoxDecoration(
          color: colors.whiteColor,
          borderRadius: BorderRadius.circular(15.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(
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
              CircleAvatar(
                radius: 24.r,
                backgroundColor: colors.textColor.withValues(alpha: .1),
                child: Image.asset(
                  (widget.index == 0)
                      ? 'assets/images/Vector.png'
                      : 'assets/images/return-product-icon 1.png',
                  width: 24.w,
                  height: 24.h,
                ), //todo
              ),
              TypeWriterEffect(
                text: (widget.index == 0) ? 'receipt'.tr : 'returns'.tr,
              ), //todo
            ],
          ),
        ),
      ),
    );
  }
}
