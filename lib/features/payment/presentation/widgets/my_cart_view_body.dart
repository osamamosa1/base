import 'package:almottaheda/features/payment/presentation/widgets/payment_methods_bottom_sheet.dart';
import 'package:almottaheda/features/payment/presentation/widgets/total_price_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/adapters.dart';

import '../../../../core/widgets/custom_button.dart';
import '../../data/repo/checkout_repo_impl.dart';
import '../cubit/payment_cubit.dart';

class MyCartScreenBody extends StatelessWidget {
  const MyCartScreenBody({super.key});

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          const SizedBox(height: 18),

          // 🔹 لستة المنتجات من Hive
          Expanded(
            child: FutureBuilder(
              future: Hive.openBox("cartBox"),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                final box = Hive.box("cartBox");
                // final cart = Map<int, int>.from(box.get("cart", defaultValue: {}));
                final cart = List<Map<String, dynamic>>.from(
                  Hive.box("cartBox").get("cart", defaultValue: []),
                );
                final total = box.get("total", defaultValue: 0);

                if (cart.isEmpty) {
                  return const Center(
                    child: Text("Your cart is empty 🛒"),
                  );
                }

                return Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        itemCount: cart.length,
                        itemBuilder: (context, index) {
                          final item = cart[index];
                          return ListTile(
                            title: Text(item!["name"].toString()),
                            subtitle: Text("Qty: ${item["qty"]}"),
                            trailing: Text("${item["price"]} \$"),
                          );
                        },
                      ),
                    ),

                    const Divider(
                      thickness: 2,
                      height: 34,
                      color: Color(0xffC7C7C7),
                    ),

                    // 🔹 نعرض التوتال المخزن من Hive
                    TotalPrice(
                      title: 'Total',
                      value: '$total\$',
                    ),
                  ],
                );
              },
            ),
          ),

          const SizedBox(height: 16),

          CustomButton(
            text: 'Complete Payment',
            onTap: () async {
              final box = await Hive.openBox("cartBox");
              final total = box.get("total", defaultValue: 0);

              showModalBottomSheet(
                context: context,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                builder: (context) {
                  return BlocProvider(
                    create: (context) => PaymentCubit(CheckoutRepoImpl()),
                    child: PaymentMethodsBottomSheet(
                      amount: total.toString(), // من Hive
                    ),
                  );
                },
              );
            },
          ),

          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
