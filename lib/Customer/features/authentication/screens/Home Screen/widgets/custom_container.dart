import 'package:flutter/material.dart';

class CustomContainer extends StatelessWidget {
  Widget child;
  CustomContainer({
    Key? key,
    required this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.049,
      // margin: EdgeInsets.symmetric(
      //   horizontal: MediaQuery.of(context).size.width * 0.004,
      //   vertical: MediaQuery.of(context).size.height * 0.002,
      // ),
      margin: EdgeInsets.zero,
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width * 0.05,
        vertical: MediaQuery.of(context).size.height * 0.01,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(80),
      ),
      child: child,
    );
  }
}
