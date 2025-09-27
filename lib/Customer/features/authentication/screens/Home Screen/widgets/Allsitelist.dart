import 'package:flutter/material.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Home%20Screen/home_screen.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Home%20Screen/widgets/image_container.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Site%20Data%20Screen/site_detail_screen.dart';

class AllSitesList extends StatelessWidget {
  const AllSitesList({
    required this.siteData,
    Key? key,
  }) : super(key: key);

  final List<SiteData> siteData;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: ScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 4.0,
        mainAxisSpacing: 4.0,
        childAspectRatio: 1 / 1.65,
      ),
      itemCount: siteData.length,
      itemBuilder: (context, index) {
        return _buildSiteCard(context, siteData[index]);
      },
    );
  }

  Widget _buildSiteCard(BuildContext context, SiteData site) {
    return Card(
      shadowColor: Colors.grey,
      surfaceTintColor: Colors.white,
      elevation: 10,
      child: InkWell(
        onTap: () {
          
          // You might need to adjust this navigation based on your app's structure
        
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ImageContainer(
              width: MediaQuery.of(context).size.width * 0.5,
              height: MediaQuery.of(context).size.height * 0.23,
              borderRadius: 10,
              imageUrl: site.image,
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    site.title.split('.').lastOrNull ?? site.title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                    softWrap: true,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        site.itemType,
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                  Row(
                    children: [
                      SizedBox(width: MediaQuery.of(context).size.width * 0.01),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.blue,
                        ),
                        height: MediaQuery.of(context).size.height * 0.027,
                        width: MediaQuery.of(context).size.width * 0.17,
                        child: Center(
                          child: Text(
                            '\u20B9 ${site.price}',
                            style: TextStyle(fontSize: 12, color: Colors.white),
                          ),
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}