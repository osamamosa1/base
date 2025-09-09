// ignore_for_file: unused_import

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '/features/home/presentation/screens/home_screen.dart';
import '/features/settings/presentaion/screens/settings.dart';
import '/features/stock/presentaion/cubit/get_stock_categories_cubit/get_stock_categories_cubit.dart';
import '/features/stock/presentaion/cubit/get_stock_list_product_cubit/get_stock_list_product_cubit.dart';
import '/features/stock/presentaion/screens/stock.dart';
import '/injection_container.dart';

part 'bottom_nav_bar_state.dart';

class BottomNavBarCubit extends Cubit<BottomNavBarState> {
  BottomNavBarCubit() : super(const BottomNavBarState());

  int currentIndex = 0;
  final List<Widget> screens = [
    const SettingsScreen(),
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              ServiceLocator.instance<GetStockCategoriesCubit>()
                ..getStockCategories(),
        ),
        BlocProvider(
          create: (context) =>
              ServiceLocator.instance<GetStockListProductCubit>(),
        ),
      ],
      child: const StockScreen(),
    ),
    const SettingsScreen(),
  ];

  Future<void> changeCurrentScreen({required int index}) async {
    currentIndex = index;
    emit(BottomNavBarState(index: currentIndex));
  }
}
