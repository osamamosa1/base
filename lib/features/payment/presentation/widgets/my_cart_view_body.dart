import 'package:almottaheda/features/payment/presentation/widgets/payment_methods_bottom_sheet.dart';
import 'package:almottaheda/features/payment/presentation/widgets/total_price_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/custom_button.dart';
import '../../data/repo/checkout_repo_impl.dart';
import '../cubit/payment_cubit.dart';
import 'cart_info_item.dart';

class MyCartScreenBody extends StatelessWidget {
  const MyCartScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    String orderSubtotal='42',shipping='8',discount='0';
    String total='${int.parse(orderSubtotal)+int.parse(shipping)-int.parse(discount)}';
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          const SizedBox(
            height: 18,
          ),
          Expanded(child: Image.asset('assets/images/basket_image.png')),
          const SizedBox(
            height: 25,
          ),
           OrderInfoItem(
            title: 'Order Subtotal',
            value: orderSubtotal+r'$',
          ),
          const SizedBox(
            height: 3,
          ),
           OrderInfoItem(
            title: 'Discount',
            value: discount+r'$',
          ),
          const SizedBox(
            height: 3,
          ),
           OrderInfoItem(
            title: 'Shipping',
            value: shipping+r'$',
          ),
          const Divider(
            thickness: 2,
            height: 34,
            color: Color(0xffC7C7C7),
          ),
           TotalPrice(title: 'Total', value:total+r'$'),
          const SizedBox(
            height: 16,
          ),
          CustomButton(
            text: 'Complete Payment',
            onTap: () {
              // Navigator.of(context).push(MaterialPageRoute(builder: (context) {
              //   return const PaymentDetailsView();
              // }));

              showModalBottomSheet(
                  context: context,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  builder: (context) {
                    return BlocProvider(
                      create: (context) => PaymentCubit(CheckoutRepoImpl()),
                      child:  PaymentMethodsBottomSheet(amount:total ,),
                    );
                  });
            },
          ),
          const SizedBox(
            height: 12,
          ),
        ],
      ),
    );
  }
}
