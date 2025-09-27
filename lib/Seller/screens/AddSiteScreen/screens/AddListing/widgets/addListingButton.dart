import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class AddListingButton extends StatelessWidget {
  AddListingButton({
    super.key,
    required this.btnText,
    required this.width,
    required this.btnHoriMargin,
    required this.btnVerMargin,
    required this.btnColor,
    required this.borderRadius,
    required this.txtColor,
  });
  final String btnText;
  final double btnHoriMargin;
  final double btnVerMargin;
  final Color btnColor;
  final double width;
  final double borderRadius;
  final Color txtColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
          horizontal: btnHoriMargin, vertical: btnVerMargin),
      child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              fixedSize: Size.fromWidth(width),
              backgroundColor: btnColor, // Change the button's background color
            ),
            // onPressed: () => Get.to(() => nextWidgetBuilder(context)),
            onPressed: () {},
            //      onPressed: () {
            //   Navigator.of(context).push(
            //     MaterialPageRoute(builder: (context) => nextWidgetBuilder(context)),
            //   );
            // },
            child: Text(
              btnText,
              style: TextStyle(color: txtColor),
            ),
          )),
    );
  }
}
