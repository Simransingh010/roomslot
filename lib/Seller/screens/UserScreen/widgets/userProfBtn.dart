import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class UserProfButton extends StatelessWidget {
  UserProfButton({
    super.key,
    required this.btnText,
    required this.btnHoriMargin,
    required this.btnVerMargin,
    required this.nextWidgetBuilder,
  });
  final String btnText;
  final double btnHoriMargin;
  final double btnVerMargin;
  Function(BuildContext) nextWidgetBuilder;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
          horizontal: btnHoriMargin, vertical: btnVerMargin),
      child: SizedBox(
          width: double.infinity,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.blue.shade800,
                  Colors.blue.shade200,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
              ),
              // style: ElevatedButton.styleFrom
              // (
              // ),
              // onPressed: () => Get.to(() => nextWidgetBuilder(context)),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                      builder: (context) => nextWidgetBuilder(context)),
                );
              },
              child: Text(btnText),
            ),
          )),
    );
  }
}
