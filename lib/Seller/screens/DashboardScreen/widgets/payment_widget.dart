import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:hill_quest/Customer/models/payment_model.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';

class PaymentWidget extends StatefulWidget {
  const PaymentWidget({super.key, required this.payments});

  final List<PaymentModel> payments;

  @override
  State<PaymentWidget> createState() => _PaymentWidgetState();
}

class _PaymentWidgetState extends State<PaymentWidget> {
  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);
    return DefaultTabController(
      length: 3,
      child: SafeArea(
        child: Column(
          children: [
            TabBar(
              dividerColor: Colors.transparent,
              labelPadding: EdgeInsets.symmetric(
                horizontal: MediaQuery.of(context).size.width * 0.01,
              ),
              padding: EdgeInsets.zero,
              indicatorSize: TabBarIndicatorSize.tab,
              indicatorPadding: EdgeInsets.zero,
              indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(50), color: Colors.blue),
              isScrollable: false,
              automaticIndicatorColorAdjustment: true,
              labelColor: dark ? Colors.white : Colors.white,
              labelStyle: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              unselectedLabelColor: dark ? Colors.white : Colors.black,
              unselectedLabelStyle: TextStyle(
                backgroundColor: dark ? Colors.transparent : Colors.transparent,
              ),
              tabs: [
                Tab(
                  text: "Payments",
                ),
                Tab(
                  text: "Settlements",
                ),
                Tab(
                  text: "Refunds",
                ),
              ],
            ),
            const SizedBox(height: RSizes.spaceBtwInputFields),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.3,
              child: TabBarView(
                children: [
                  ListView.builder(
                    itemCount: widget.payments.length,
                    itemBuilder: (context, index) {
                      return Card(
                        child: SizedBox(
                          height: MediaQuery.of(context).size.height * 0.06,
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal:
                                    MediaQuery.of(context).size.width * 0.005),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "₹${widget.payments[index].payment}",
                                  style: TextStyle(fontSize: RSizes.fontSizeMd),
                                ),
                                Text(
                                  '${widget.payments[index].paymentcode}',
                                  style: TextStyle(
                                      fontSize: RSizes.fontSizeMd,
                                      color: Colors.blue),
                                ),
                                Text(
                                  widget.payments[index].time,
                                  style: TextStyle(fontSize: RSizes.fontSizeMd),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  Center(child: Text("Settlements")),
                  Center(child: Text("Refunds")),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
