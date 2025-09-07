import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '/config/locale/app_localizations.dart';
import '/core/utils/values/text_styles.dart';
import '/core/widgets/diff_img.dart';
import '/core/widgets/error_text.dart';
import '/core/widgets/gaps.dart';
import '/features/vendor_sales_returns/domain/entity/sales_returns_invoices_entity.dart';
import '/features/vendor_sales_returns/presentaion/cubit/vendor_returns_details_cubit/vendor_returns_details_cubit.dart';
import '/features/vendor_sales_returns/presentaion/widgets/vendor_sales_return_item.dart';

class VendorReturnsDetailsScreen extends StatelessWidget {
  final int id;

  const VendorReturnsDetailsScreen({required this.id, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('receiveReturnDetails'.tr)),
      body: Padding(
        padding: EdgeInsets.all(15.0.r),
        child: BlocBuilder<VendorReturnsDetailsCubit, VendorReturnsDetailsState>(
          builder: (context, state) {
            if (state is VendorReturnsDetailsLoading) {
              return Center(child: CircularProgressIndicator());
            } else if (state is VendorReturnsDetailSuccess) {
              final result = state.resp.data as List<VendorSalesReturnsEntity>;
              // Assuming you want the first entity in the list
              final detailsEntity = result.isNotEmpty ? result[0] : null;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  VendorSalesReturnItem(
                    item: detailsEntity ?? VendorSalesReturnsEntity(),
                  ),
                  Gaps.vGap20,
                  if (detailsEntity?.items != null &&
                      detailsEntity!.items!.isNotEmpty) ...[
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.all(10.0.r),
                        child: ListView.separated(
                          itemCount: detailsEntity.items?.length ?? 0,
                          separatorBuilder: (context, index) => Gaps.vGap12,
                          itemBuilder: (context, index) {
                            final book = detailsEntity.items?[index];
                            return Row(
                              children: [
                                DiffImage(
                                  height: 93.h,
                                  width: 80.w,
                                  borderRadius: BorderRadius.circular(5.r),
                                  image: detailsEntity.items?[index].photo,
                                  userName:
                                      detailsEntity.items?[index].itemName,
                                ),
                                Gaps.hGap16,
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      book?.itemName ?? '',
                                      style: TextStyles.bold14(),
                                    ),
                                    Gaps.vGap18,
                                    Text(' الكمية :  ${book?.quantity ?? 0}'),
                                    // Add other fields from `Book` if available
                                  ],
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                  ] else
                    Center(child: const Text("لا توجد منتجات لعرضها")),
                ],
              );
            } else if (state is VendorReturnsDetailsError) {
              return ErrorText(
                width: ScreenUtil().screenWidth,
                text: '${state.errorMessage}',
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
