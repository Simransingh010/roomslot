import 'package:flutter/material.dart';
import 'package:hill_quest/Customer/features/authentication/screens/AddSiteScreen/widgets/photoUpload.dart';
import 'package:hill_quest/Seller/common/widgets/SellerBottomNavigationBar.dart';
import 'package:hill_quest/utils/constants/sizes.dart';

class Upload extends StatelessWidget {
  final String itemId;
  final String itemType;

  const Upload({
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
        title: Text(
          'Upload Media',
          style: TextStyle(
              fontSize: RSizes.fontSizeMd,
              fontWeight: FontWeight.bold,
              letterSpacing: 1),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              onTap: () => _skipToLEDList(context),
              child: Text(
                'Skip',
                style: TextStyle(
                  fontSize: RSizes.fontSizeLg,
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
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
