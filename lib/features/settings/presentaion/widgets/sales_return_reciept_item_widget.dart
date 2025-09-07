import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '/core/utils/values/text_styles.dart';
import '/core/widgets/gaps.dart';
import '/features/settings/domain/entity/sales_recipe_entity.dart';
import '/injection_container.dart';

class ReceiptsItemWidget extends StatefulWidget {
  final bool isNeedRecipeStatus;
  final SalesRecipeEntity salesRecipeentity;

  const ReceiptsItemWidget({
    super.key,
    required this.salesRecipeentity,
    required this.isNeedRecipeStatus,
  });

  @override
  State<ReceiptsItemWidget> createState() => _ReceiptsItemWidgetState();
}

class _ReceiptsItemWidgetState extends State<ReceiptsItemWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity.w,
      height: 98.h,
      decoration: BoxDecoration(
        color: colors.whiteColor,
        borderRadius: BorderRadius.circular(15.r),
        boxShadow: [
          BoxShadow(
            color: colors.textColor.withAlpha(20), // lighter shadow
            offset: Offset(0, 2), // vertical shadow
            blurRadius: 3,
            spreadRadius: .5,
          ),
          BoxShadow(
            color: colors.textColor.withAlpha(50), // consistent alpha
            offset: Offset(3, 0), // horizontal shadow
            blurRadius: 4,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(8.0.r),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'الرقم المرجعي : ${widget.salesRecipeentity.recipeNumber ?? 0}',
                ),
                (widget.isNeedRecipeStatus)
                    ? Container(
                        width: 53.w,
                        height: 20.h,
                        decoration: BoxDecoration(
                          color:
                              (widget.salesRecipeentity.recipeStatus == 'جديدة')
                              ? Colors.green.withValues(alpha: 160)
                              : colors.errorColor.withValues(alpha: 160),
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Center(
                          child: Text(
                            widget.salesRecipeentity.recipeStatus ?? '',
                            style: TextStyles.medium10(
                              color:
                                  (widget.salesRecipeentity.recipeStatus ==
                                      'جديدة')
                                  ? Colors.green
                                  : colors.errorColor,
                            ),
                          ),
                        ),
                      )
                    : SizedBox(),
              ],
            ),
            Row(
              children: [
                Image.asset('assets/images/calander.png'),
                Text(
                  '\t${widget.salesRecipeentity.recipeDate ?? ''}',
                  style: TextStyles.semiBold14(),
                ),
                Gaps.hGap50,
                Image.asset('assets/images/alarm.png'),
                Text(
                  '\t${widget.salesRecipeentity.recipeTime ?? ''}',
                  style: TextStyles.semiBold14(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
