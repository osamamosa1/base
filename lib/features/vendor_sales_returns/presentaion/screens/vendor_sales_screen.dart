import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '/config/locale/app_localizations.dart';
import '/config/routes/app_routes.dart';
import '/core/widgets/error_text.dart';
import '/core/widgets/gaps.dart';
import '/features/vendor_sales_returns/domain/entity/sales_returns_invoices_entity.dart';
import '/features/vendor_sales_returns/presentaion/cubit/vendor_sales_cubit/vendor_sales_cubit.dart';
import '/features/vendor_sales_returns/presentaion/cubit/vendor_sales_cubit/vendor_sales_state.dart';
import '/features/vendor_sales_returns/presentaion/widgets/vendor_sales_return_item.dart';

class VendorSalesScreen extends StatelessWidget {
  const VendorSalesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('استلامات البيع')),
      body: Padding(
        padding: EdgeInsets.all(20.0.r),
        child: BlocBuilder<VendorSalesCubit, VendorSalesState>(
          builder: (context, state) {
            if (state is VendorSalesLoading) {
              return Center(child: CircularProgressIndicator());
            }
            if (state is VendorSalesSuccess) {
              final vendorSales =
                  state.resp.data as List<VendorSalesReturnsEntity>;
              return vendorSales.isNotEmpty
                  ? ListView.separated(
                      itemCount: vendorSales.length,
                      separatorBuilder: (context, index) => Gaps.vGap20,
                      itemBuilder: (context, index) => InkWell(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            Routes.vendorSalesDetailsRoute,
                            arguments: vendorSales[index].id,
                          );
                        },
                        child: VendorSalesReturnItem(item: vendorSales[index]),
                      ),
                    )
                  : ErrorText(
                      width: ScreenUtil().screenWidth,
                      text: "noData".tr,
                    );
            } else if (state is VendorSalesError) {
              return Center(
                child: ErrorText(
                  width: ScreenUtil().screenWidth,
                  text: state.errorMessage.toString(),
                ),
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
