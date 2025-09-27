import 'package:flutter/material.dart';
import 'package:hill_quest/Customer/features/authentication/screens/AddSiteScreen/screens/AddListing/addListing.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';

class UploadNextButton extends StatelessWidget {
  final String itemId;
  final String itemType;
  final bool isEnabled;
  final int imageCount;

  const UploadNextButton({
    Key? key,
    required this.itemId,
    required this.itemType,
    required this.isEnabled,
    required this.imageCount,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.07,
      width: MediaQuery.of(context).size.width * 0.3,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isEnabled
                ? dark
                    ? [Colors.blue.shade800, Colors.blue.shade200]
                    : [Colors.blue.shade800, Colors.blue.shade200]
                : [Colors.grey, Colors.grey],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            shadowColor: Colors.transparent,
            backgroundColor: Colors.transparent,
          ),
          onPressed: isEnabled
              ? () {
                  if (imageCount >= 2) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AddListing(
                          itemId: int.parse(itemId),
                          itemType: itemType,
                        ),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please upload at least 2 images before proceeding.'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                }
              : null,
          child: Text(
            'Next',
            style: TextStyle(color: isEnabled ? (dark ? Colors.black : Colors.white) : Colors.grey[300]),
          ),
        ),
      ),
    );
  }
}
