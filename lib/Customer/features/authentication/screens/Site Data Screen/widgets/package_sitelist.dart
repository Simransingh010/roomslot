import 'package:flutter/material.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Site Data Screen/widgets/package_user_detail.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Home%20Screen/widgets/image_container.dart';
import 'package:hill_quest/data/remote_service/models/response_models/get_homepage_response_model.dart';

class PackageSiteList extends StatefulWidget {
  PackageSiteList({
    required this.siteData,
    required this.onTap,
    super.key,
  });

  final List<ExplorePackage> siteData;
  final Function(Explore) onTap;

  @override
  State<PackageSiteList> createState() => _SiteListState();
}

class _SiteListState extends State<PackageSiteList> {
  @override
  Widget build(BuildContext context) {
    if (widget.siteData.isEmpty) {
      return Center(
        child: Text(
          'No package available for this city',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      );
    }

    return GridView.builder(
      physics: ScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 4.0,
          mainAxisSpacing: 4.0,
          childAspectRatio: 1 / 1.3),
      itemCount: widget.siteData.length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => UserPackageDetailScreen(
                  packageName: widget.siteData[index].name,
                  packageId: widget.siteData[index].id.toString(),
                ),
              ),
            );
          },
          child: Card(
            shadowColor: Colors.grey,
            surfaceTintColor: Colors.white,
            elevation: 10,
            child: SizedBox(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ImageContainer(
                    width: MediaQuery.of(context).size.width * 0.5,
                    height: MediaQuery.of(context).size.height * 0.23,
                    borderRadius: 10,
                    imageUrl: widget.siteData[index].image ?? '',
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          softWrap: true,
                          overflow: TextOverflow.ellipsis,
                          widget.siteData[index].name.split('.').lastOrNull ??
                              widget.siteData[index].name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                // Icon(
                                //   Icons.stars,
                                //   size: 12,
                                // ),
                                SizedBox(
                                  width: 6,
                                ),
                                // Text(siteData[index].s,
                                //     style: TextStyle(fontSize: 12)),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.01,
                        ),
                        // Row(
                        //   children: [
                        //     SizedBox(
                        //         width:
                        //             MediaQuery.of(context).size.width * 0.01),
                        //     Container(
                        //       decoration: BoxDecoration(
                        //         borderRadius: BorderRadius.circular(10),
                        //         color: Colors.blue,
                        //       ),
                        //       height:
                        //           MediaQuery.of(context).size.height * 0.027,
                        //       width: MediaQuery.of(context).size.width * 0.17,
                        //       // child: Center(
                        //       //   child: Text(
                        //       //     '\u20B9 ${widget.siteData[index].}',
                        //       //     style: TextStyle(
                        //       //       fontSize: 12,
                        //       //       color: Colors.white,
                        //       //     ),
                        //       //   ),
                        //     ),
                        //     // )
                        //   ],
                        // )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
