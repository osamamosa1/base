// ignore_for_file: avoid_unnecessary_containers

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '/core/utils/values/text_styles.dart';
import '/core/widgets/gaps.dart';
import '/features/settings/domain/entity/sales_recipe_entity.dart';
import '/features/settings/presentaion/widgets/sales_return_reciept_item_widget.dart';

class SalesReturnsRecipetDetailsScreen extends StatefulWidget {
  final SalesRecipeEntity salesRecipeentity;
  final String screenTitle;

  const SalesReturnsRecipetDetailsScreen({
    required this.salesRecipeentity,
    required this.screenTitle,
    super.key,
  });

  @override
  State<SalesReturnsRecipetDetailsScreen> createState() =>
      _SalesReturnsRecipetDetailsScreenState();
}

class _SalesReturnsRecipetDetailsScreenState
    extends State<SalesReturnsRecipetDetailsScreen> {
  List<Book>? booksList;

  @override
  void initState() {
    super.initState();
    booksList = widget.salesRecipeentity.products;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.screenTitle)),
      body: Padding(
        padding: EdgeInsets.all(15.0.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ReceiptsItemWidget(
              salesRecipeentity: widget.salesRecipeentity,
              isNeedRecipeStatus: false,
            ),
            Gaps.vGap20,
            if (booksList != null && booksList!.isNotEmpty) ...[
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(10.0.r),
                  child: ListView.separated(
                    itemCount: booksList!.length,
                    separatorBuilder: (context, index) => Gaps.vGap12,
                    itemBuilder: (context, index) {
                      final book = booksList![index];
                      return Container(
                        child: Row(
                          children: [
                            Container(
                              //todo difImage
                              height: 93.h,
                              width: 80.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5.r),
                                image: DecorationImage(
                                  image: AssetImage(book.bookImage ?? ''),
                                ),
                              ),
                            ),
                            Gaps.hGap16,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  book.bookName ?? '',
                                  style: TextStyles.bold14(),
                                ),
                                Gaps.vGap18,
                                Text(' الكمية :  ${book.qantity ?? 0}'),
                                // Add other fields from `Book` if available
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ] else
              const Text("لا توجد منتجات لعرضها"),
          ],
        ),
      ),
    );
  }
}
