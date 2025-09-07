import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '/config/locale/app_localizations.dart';
import '/config/routes/app_routes.dart';
import '/core/widgets/error_text.dart';
import '/core/widgets/gaps.dart';
import '/features/vendor_sales_returns/domain/entity/sales_returns_invoices_entity.dart';
import '/features/vendor_sales_returns/presentaion/cubit/vendor_returns_cubit/vendor_returns_cubit.dart';
import '/features/vendor_sales_returns/presentaion/widgets/vendor_sales_return_item.dart';
import '/injection_container.dart';

class VendorReturnScreen extends StatelessWidget {
  const VendorReturnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('استلامات المرتجع')),
      body: Padding(
        padding: EdgeInsets.all(15.0.r),
        child: BlocBuilder<VendorReturnsCubit, VendorReturnsState>(
          builder: (context, state) {
            if (state is VendorReturnsLoading) {
              return ListView.separated(
                itemCount: 7,
                separatorBuilder: (context, index) => Gaps.vGap16,
                itemBuilder: (context, index) => Shimmer.fromColors(
                  baseColor: Colors.grey.shade300, // light grey base
                  highlightColor: Colors.grey.shade100, // brighter shimmer
                  child: Container(
                    width: double.infinity.w,
                    height: 98.h,
                    decoration: BoxDecoration(
                      color: colors.textColor.withValues(alpha: 200),
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                  ),
                ),
              );
            } else if (state is VendorReturnsSuccess) {
              final returnsList =
                  state.resp.data as List<VendorSalesReturnsEntity>;
              return returnsList.isEmpty
                  ? Center(
                      child: ErrorText(
                        width: ScreenUtil().screenWidth,
                        text: 'noData'.tr,
                      ),
                    )
                  : ListView.separated(
                      itemBuilder: (context, index) => InkWell(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            Routes.vendorReturnsDetailsRoute,
                            arguments: returnsList[index].id,
                          );
                        },
                        child: VendorSalesReturnItem(item: returnsList[index]),
                      ),
                      separatorBuilder: (context, index) => Gaps.vGap16,
                      itemCount: returnsList.length,
                    );
            } else if (state is VendorReturnsError) {
              return ErrorText(
                width: double.infinity,
                text: state.errorMessage.toString(),
              );
            } else {
              return SizedBox();
            }
          },
        ),
      ),
    );
  }
}
