import 'dart:developer';

import 'package:almottaheda/core/api/api-keys.dart';
import 'package:almottaheda/features/payment/data/models/amount_model/details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_paypal_payment/flutter_paypal_payment.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/widgets/custom_button.dart';
import '../../data/models/amount_model/paypal_amount_model.dart';
import '../../data/models/payment_intent_input_model.dart';
import '../../data/models/paypal_item_list_model/item.dart';
import '../../data/models/paypal_item_list_model/item_list_model.dart';
import '../cubit/payment_cubit.dart';
import '../screens/my_cart_screen.dart';
import '../screens/thank_you_screen.dart';

class CustomButtonBlocConsumer extends StatelessWidget {
  const CustomButtonBlocConsumer({
    super.key,
    required this.isPaypal,
    required this.amount,
  });

  final bool isPaypal;
  final String amount;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PaymentCubit, PaymentState>(
      listener: (context, state) {
        if (state is PaymentSuccess) {
          Navigator.of(context)
              .pushReplacement(MaterialPageRoute(builder: (context) {
            return  ThankYouView(amount: amount,);
          }));
        }

        if (state is PaymentFailure) {
          Navigator.of(context).pop();
          SnackBar snackBar = SnackBar(content: Text(state.errMessage));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
      },
      builder: (context, state) {
        return CustomButton(
            onTap: () {
              if (isPaypal) {
                var transctionsData = getTransctionsData();
                exceutePaypalPayment(context, transctionsData);
              } else {
                excuteStripePayment(context:context,amount:amount );
              }
            },
            isLoading: state is PaymentLoading ? true : false,
            text: 'Continue');
      },
    );
  }

  void excuteStripePayment({required BuildContext context,required String amount}) {
    PaymentIntentInputModel paymentIntentInputModel = PaymentIntentInputModel(
      amount: amount,
      currency: 'USD',
      cusomerId: 'cus_T0MCm1N7hpVPh9',
    );
    BlocProvider.of<PaymentCubit>(context)
        .makePayment(paymentIntentInputModel: paymentIntentInputModel);
  }

  ({PaypalAmountModel amount, ItemListModel itemList}) getTransctionsData(){
    final box = Hive.box("cartBox");
    final cart = List<Map<String, dynamic>>.from(
      Hive.box("cartBox").get("cart", defaultValue: []),
    );
    final total = box.get("total", defaultValue: 0);
    final orders = cart.map((item) {
      return OrderItemModel(
        quantity: item["qty"],
        currency: item["currency"],
        name: item["name"],
        price: item["price"].toString(),
      );
    }).toList();

    // إنشاء PaypalAmountModel
    var paypalAmount = PaypalAmountModel(
      total: total.toString(),
      currency: 'USD',
      details: Details(
        shippingDiscount: 0,
        shipping: '0',
        subtotal: total.toString(),
      ),
    );

     var paypalItemList=ItemListModel(orders: orders);
     return (amount: paypalAmount, itemList: paypalItemList);
  }
  void exceutePaypalPayment(BuildContext context, ({PaypalAmountModel amount, ItemListModel itemList}) transctionsData) {


    Navigator.of(context).push(MaterialPageRoute(
      builder: (BuildContext context) => PaypalCheckoutView(
        sandboxMode: true,
        clientId: ApiKeys.paypalClintId,
        secretKey: ApiKeys.paypalSecretKey,
        transactions: [
          {
            "amount": transctionsData.amount.toJson(),
            "description": "The payment transaction description.",
            "item_list": transctionsData.itemList.toJson(),
          }
        ],
        note: "Contact us for any questions on your order.",
        onSuccess: (Map params) async {
          log("onSuccess: $params");
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) {
              return  ThankYouView(amount: amount,);
            }),
                (route) {
              if (route.settings.name == '/') {
                return true;
              } else {
                return false;
              }
            },
          );
        },
        onError: (error) {
          SnackBar snackBar = SnackBar(content: Text(error.toString()));
          log(error.toString());
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) {
              return const MyCartScreen();
            }),
                (route) {
              return false;
            },
          );
        },
        onCancel: () {
          print('cancelled:');
          Navigator.pop(context);
        },
      ),
    ));
  }
}