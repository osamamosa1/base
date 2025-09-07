// ignore_for_file: public_member_api_docs, sort_constructors_first, must_be_immutable, deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '/core/utils/values/text_styles.dart';
import '/core/widgets/diff_img.dart';
import '/core/widgets/gaps.dart';
import '/features/stock/domain/book_grid_item.dart';
import '/injection_container.dart';

class StockBookGridItem extends StatefulWidget {
  StockGridItemEntity stockGridItemEntity;
  StockBookGridItem({super.key, required this.stockGridItemEntity});

  @override
  State<StockBookGridItem> createState() => _StockBookGridItemState();
}

class _StockBookGridItemState extends State<StockBookGridItem> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 252.h,
      // color: colors.errorColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Image Container
          Container(
            padding: EdgeInsets.all(8.r),
            height: 200.h,
            decoration: BoxDecoration(
              color: colors.whiteColor,
              borderRadius: BorderRadius.circular(15.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 4,
                  spreadRadius: 0,
                  offset: Offset(0, 0),
                ),
              ],
            ),
            child: DiffImage(
              width: 150.w,
              height: 150.h,
              image: widget.stockGridItemEntity.bookImage ?? '',
              userName: widget.stockGridItemEntity.bookName ?? '',
              borderRadius: BorderRadius.circular(15.r),
              fitType: BoxFit.cover,
            ),
          ),

          Gaps.vGap12,
          Text(
            widget.stockGridItemEntity.bookName ?? '',
            style: TextStyles.regular16(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Gaps.vGap10,
          Text(
            ' متاح بالمخزن  : ${widget.stockGridItemEntity.availableInStock ?? 0}', // or your actual text
            maxLines: 1,
            style: TextStyles.regular14(color: Colors.grey),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
