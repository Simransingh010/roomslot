import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:hill_quest/data/remote_service/models/response_models/get_homepage_response_model.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Site%20Data%20Screen/site_detail_screen.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Site Data Screen/widgets/package_user_detail.dart';

class CustomCarouselSlider extends StatelessWidget {
  CustomCarouselSlider({super.key, required this.siteData});
  final List<ElementItem> siteData;
  final List<Map<String, String>> carouselItems = [
    {
      "image":
          "https://www.trimitiy.com/assets/images/services/hoarding/Best-Hoarding-Design-in-Pune-1.jpg",
    },
    {
      "image":
          "https://mlam4xmuoysj.i.optimole.com/hRG3w0k-H2h4uyAp/w:950/h:500/q:auto/https://www.paramountoverseas.com/wp-content/uploads/2018/11/southern-travels-india-tourism-hoardings.jpg",
    },
    {
      "image":
          "https://5.imimg.com/data5/SELLER/Default/2020/12/BS/OS/PA/37260617/led-sign-board-500x500.jpeg",
    },
    // Add more items as needed
  ];

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(
        enlargeFactor: 2,
        height: MediaQuery.of(context).size.height * 0.3,
        animateToClosest: true,
        enableInfiniteScroll: true,
        autoPlayCurve: Curves.easeInOutCubicEmphasized,
        autoPlayAnimationDuration: const Duration(seconds: 2),
        aspectRatio: 16 / 9, // onlyAdjust the aspect ratio as desired
        viewportFraction: 1.0, // Set to 1.0 to use the full width
        autoPlay: true,
        autoPlayInterval: const Duration(seconds: 5),
        disableCenter: false,
        pauseAutoPlayOnTouch: false,
        scrollDirection: Axis.horizontal,
        enlargeCenterPage: true,
        enlargeStrategy: CenterPageEnlargeStrategy.height,
      ),
      items: List.generate(siteData.length, (index) {
        final item = siteData[index];
        return InkWell(
          onTap: () {
            _handleItemTap(context, item);
          },
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: CachedNetworkImageProvider(
                  carouselItems[index % carouselItems.length]['image']!,
                ),
                fit: BoxFit.cover,
              ),
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Stack(
              children: [
                Positioned(
                  left: 10.0,
                  top: 10.0,
                  child: Text(
                    item.data.split(',').length > 1
                        ? item.data.split(',')[1].trim()
                        : item.data,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22.0,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                          offset: Offset(2.0, 2.0),
                          blurRadius: 3.0,
                          color: Colors.black.withOpacity(0.5),
                        ),
                      ],
                    ),
                  ),
                ),
                // if (item.caption != null)
                //   Positioned(
                //     left: 10.0,
                //     bottom: 10.0,
                //     child: Text(
                //       item.caption,
                //       style: TextStyle(
                //         color: Colors.white,
                //         fontSize: 16.0,
                //         fontWeight: FontWeight.w500,
                //         shadows: [
                //           Shadow(
                //             offset: Offset(1.0, 1.0),
                //             blurRadius: 2.0,
                //             color: Colors.black.withOpacity(0.5),
                //           ),
                //         ],
                //       ),
                //     ),
                //   ),
              ],
            ),
          ),
        );
      }),
    );
  }

  void _handleItemTap(BuildContext context, ElementItem item) {
    final parts = item.data.split(',');
    if (parts.length != 2) return;

    final id = int.tryParse(
      item.data.split(',').length > 1
          ? item.data.split(',')[0].trim()
          : item.data.split(',')[0].trim(),
    );
    final name = parts[1];

    if (id == null) return;

    switch (item.action) {
      case 'open_package':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => UserPackageDetailScreen(
              packageName: name,
              packageId: id.toString(),
            ),
          ),
        );
        break;
      case 'open_hoarding':
        _navigateToSiteBookingScreen(context, id, name, 'explore_hoarding');
        break;
      case 'open_ledscreen':
        _navigateToSiteBookingScreen(context, id, name, 'explore_led_screen');
        break;
    }
  }

  void _navigateToSiteBookingScreen(
      BuildContext context, int id, String title, String itemType) {
    final explore = Explore(
      id: id,
      title: title,
      itemType: itemType,
      availabilityStatus: AvailabilityStatus.fromJson({}),
      image: carouselItems[id % carouselItems.length]
          ['image']!, // You might want to pass the actual image URL here
      serviceLocation: '',
      price: 0,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SiteBookingScreen(siteData: explore),
      ),
    );
  }
}
