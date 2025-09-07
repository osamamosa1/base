import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '/core/utils/constants.dart';
import '/core/widgets/defult_text_field.dart';
import '/core/widgets/error_text.dart';
import '/core/widgets/gaps.dart';
import '/features/stock/domain/book_grid_item.dart';
import '/features/stock/domain/entity/category_item_entity.dart';
import '/features/stock/domain/entity/product_entity.dart';
import '/features/stock/presentaion/cubit/get_stock_categories_cubit/get_stock_categories_cubit.dart';
import '/features/stock/presentaion/cubit/get_stock_list_product_cubit/get_stock_list_product_cubit.dart';
import '/features/stock/presentaion/cubit/search_product_list_cubit/search_product_cubit.dart';
import '/features/stock/presentaion/widgets/stock_book_grid_item.dart';
import '/injection_container.dart';
import '../../../../core/utils/values/text_styles.dart';

class StockScreen extends StatefulWidget {
  const StockScreen({super.key});

  @override
  State<StockScreen> createState() => _StockScreenState();
}

class _StockScreenState extends State<StockScreen> {
  final TextEditingController stockSearchController = TextEditingController();
  List<ProductEntity> categoryIndexBooks = [];
  int booksItemIndex = 0;

  @override
  void initState() {
    BlocProvider.of<GetStockCategoriesCubit>(context).getStockCategories();
    stockSearchController.addListener(() {
      if (stockSearchController.text.isEmpty) {
        context.read<SearchProductistCubit>().clearSearch();
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    //-----------------------------Category Index Books

    //---------------------
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.all(15.0.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('المخزون', style: TextStyles.semiBold18()),
            Gaps.vGap20,
            MyTextFormField(
              controller: stockSearchController,
              hintText: 'ابحث علي',
              backgroundColor: Color(0xFFF2F2F2),
              prefixIcon: Icon(Icons.search, color: colors.main),
              onTap: () {
                if (stockSearchController.text.isNotEmpty) {
                  BlocProvider.of<SearchProductistCubit>(
                    context,
                  ).searchProduct(stockSearchController.text);
                } else {
                  Constants.showSnakToast(
                    context: context,
                    type: 3,
                    message: 'ادخل اسم المنتج صحيحا',
                  );
                }
              },
              onSubmit: (String text) {
                if (stockSearchController.text.isNotEmpty) {
                  BlocProvider.of<SearchProductistCubit>(
                    context,
                  ).searchProduct(stockSearchController.text);
                } else {
                  Constants.showSnakToast(
                    context: context,
                    type: 3,
                    message: 'ادخل اسم المنتج صحيحا',
                  );
                }
              },
              focusNode: FocusNode(),
            ),
            Gaps.vGap20,
            //-----------------------------categories
            SizedBox(
              height: 40.h,
              child:
                  BlocConsumer<
                    GetStockCategoriesCubit,
                    GetStockCategoriesState
                  >(
                    listener: (context, state) {
                      if (state is GetStockCategoriesSuccess) {
                        if (state.resp.data!.isNotEmpty) {
                          CategoryEntity categoryEntity = state.resp.data![0];
                          BlocProvider.of<GetStockListProductCubit>(
                            context,
                          ).getProducts(categoryEntity.id ?? 1);
                        }
                      }
                    },
                    builder: (context, state) {
                      if (state is GetStockCategoriesLoading) {
                        return Center(child: CircularProgressIndicator());
                      }
                      if (state is GetStockCategoriesSuccess) {
                        final List<CategoryEntity> categoriesList =
                            state.resp.data as List<CategoryEntity>;
                        //----------end
                        return SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: List.generate(
                              categoriesList.length,
                              (index) => InkWell(
                                onTap: () {
                                  setState(() {
                                    booksItemIndex = index;
                                  });
                                  BlocProvider.of<GetStockListProductCubit>(
                                    context,
                                  ).getProducts(categoriesList[index].id ?? 1);
                                },
                                child: Container(
                                  alignment: Alignment.center,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 15.w,
                                  ),
                                  margin: EdgeInsets.symmetric(horizontal: 5.w),
                                  height: 37.h,
                                  decoration: BoxDecoration(
                                    color: (index == booksItemIndex)
                                        ? colors.main
                                        : Colors.grey,
                                    borderRadius: BorderRadius.circular(17.r),
                                  ),
                                  child: Text(
                                    categoriesList[index].name ?? '',
                                    style: TextStyles.regular16(
                                      color: colors.whiteColor,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }
                      //-----------------
                      else if (state is GetStockCategoriesError) {
                        return SizedBox(
                          height: 50.h,
                          child: Text(
                            state.message,
                            style: TextStyles.regular16(),
                          ),
                        );
                      } else {
                        return SizedBox();
                      }
                    },
                  ),
            ),
            Gaps.vGap20,
            Expanded(
              child: (stockSearchController.text.isNotEmpty)
                  ? BlocBuilder<SearchProductistCubit, SearchProductListState>(
                      builder: (context, state) {
                        if (state is SearchProductListLoading) {
                          return Center(child: CircularProgressIndicator());
                        } else if (state is SearchProductListSuccess) {
                          final List<ProductEntity> searchResults =
                              state.resp.data as List<ProductEntity>;
                          if (searchResults.isEmpty) {
                            return Center(child: Text("لا توجد نتائج"));
                          }

                          return GridView.builder(
                            itemCount: searchResults.length,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 15.w,
                                  mainAxisSpacing: 15.h,
                                  childAspectRatio: 0.63,
                                ),
                            itemBuilder: (context, index) {
                              return StockBookGridItem(
                                stockGridItemEntity: StockGridItemEntity(
                                  id: searchResults[index].id,
                                  bookImage: searchResults[index].photo ?? '',
                                  bookName: searchResults[index].itemName ?? '',
                                  availableInStock: searchResults[index]
                                      .availableQuantity
                                      ?.toInt(),
                                ),
                              );
                            },
                          );
                        } else if (state is SearchProductListError) {
                          return Center(
                            child: Text(state.errorMessage.toString()),
                          );
                        } else {
                          return SizedBox();
                        }
                      },
                    )
                  : BlocBuilder<
                      GetStockListProductCubit,
                      GetStockListProductState
                    >(
                      builder: (context, state) {
                        if (state is GetStockListProductLoading) {
                          return Center(child: CircularProgressIndicator());
                        }
                        if (state is GetStockListProductSuccess) {
                          final products =
                              state.response.data! as List<ProductEntity>;
                          return (products.isEmpty)
                              ? Center(child: Text('لا توجد كتب في هذا القسم'))
                              : GridView.builder(
                                  itemCount: products.length,
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2,
                                        crossAxisSpacing: 15.w,
                                        mainAxisSpacing: 15.h,
                                        childAspectRatio: 0.63,
                                      ),
                                  itemBuilder: (context, index) {
                                    return StockBookGridItem(
                                      stockGridItemEntity: StockGridItemEntity(
                                        id: products[index].id,
                                        bookImage: products[index].photo ?? '',
                                        bookName:
                                            products[index].itemName ?? '',
                                        availableInStock: products[index]
                                            .availableQuantity
                                            ?.toInt(),
                                      ),
                                    );
                                  },
                                );
                        }
                        if (state is GetStockListProductError) {
                          return Center(
                            child: ErrorText(
                              width: double.infinity,
                              text: state.message,
                            ),
                          );
                        }
                        return SizedBox();
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  getProducts(int id) {
    BlocProvider.of<GetStockListProductCubit>(context).getProducts(id);
  }
}
