import 'package:flutter/material.dart';
import 'package:hill_quest/utils/constants/image_strings.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:hill_quest/utils/constants/text_strings.dart';

class EmptyPageWidgetLocalities extends StatelessWidget {
  const EmptyPageWidgetLocalities({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: MediaQuery.sizeOf(context).width,
        margin: EdgeInsets.only(
          left: 50,
          right: 50,
          top: MediaQuery.sizeOf(context).height * 0.2,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Container(
                child: Image(
                  width: 100,
                  height: 85,
                  image: AssetImage(RImages.noSiteAdded),
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Text(
              textAlign: TextAlign.center,
              RTexts.noSiteLocalitiesTitle,
              style: TextStyle(
                  fontSize: RSizes.md + 7, fontWeight: FontWeight.w700),
            ),
            SizedBox(
              height: 20,
            ),
            Text(
                textAlign: TextAlign.center,
                RTexts.noSiteLocalitiesSubTitle,
                style: TextStyle(
                    fontSize: RSizes.md - 3, fontWeight: FontWeight.w300)),
          ],
        ),
      ),
    );
  }
}
