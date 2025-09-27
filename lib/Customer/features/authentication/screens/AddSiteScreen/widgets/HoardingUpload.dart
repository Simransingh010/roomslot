import 'package:flutter/material.dart';
import 'package:hill_quest/Customer/features/authentication/screens/AddSiteScreen/widgets/photoUpload.dart';
import 'package:hill_quest/Seller/common/widgets/SellerBottomNavigationBar.dart';
import 'package:hill_quest/utils/constants/sizes.dart';

class HoardingUpload extends StatelessWidget {
  final String itemId;
  final String itemType;

  const HoardingUpload({
    Key? key,
    required this.itemId,
    required this.itemType,
  }) : super(key: key);

  void _skipToLEDList(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
          builder: (context) =>
              SellerBottomNavigationBar(selectedIndex: 1, initialTab: 'led')),
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Upload Media'),
        actions: [
          TextButton(
            onPressed: () => _skipToLEDList(context),
            child: Text('Skip',
                style: TextStyle(
                    fontSize: RSizes.md,
                    color: Theme.of(context).primaryColor,
                    fontWeight: FontWeight.bold)),
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    children: [
                      Expanded(
                        child: UploadMediaScreen(
                          itemId: itemId,
                          itemType: itemType,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
