// import 'package:flutter/material.dart';
// import 'package:hill_quest/Customer/features/authentication/screens/Home%20Screen/widgets/image_container.dart';
// import 'package:hill_quest/Customer/models/sites_data_model.dart';
// import 'package:hill_quest/utils/constants/sizes.dart';

// class SellerBooking extends StatefulWidget {
//   const SellerBooking({super.key});

//   @override
//   _SellerBookingState createState() => _SellerBookingState();
// }

// class _SellerBookingState extends State<SellerBooking>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 3, vsync: this);
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           'My Bookings',
//           style: TextStyle(
//             fontSize: RSizes.md,
//           ),
//         ),
//         bottom: TabBar(
//           labelStyle: const TextStyle(fontWeight: FontWeight.bold),
//           unselectedLabelColor: Colors.grey,
//           labelColor: Colors.blue,
//           controller: _tabController,
//           indicator: const UnderlineTabIndicator(
//             borderSide: BorderSide(width: 2.0, color: Colors.blue),
//             insets: EdgeInsets.symmetric(horizontal: 16.0),
//           ),
//           tabs: const [
//             Tab(text: 'Upcoming'),
//             Tab(text: 'Completed'),
//             Tab(text: 'Cancelled'),
//           ],
//         ),
//       ),
//       body: TabBarView(
//         controller: _tabController,
//         children: [
//           Container(
//             margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//             child: SizedBox(
//               height: MediaQuery.of(context).size.height,
//               width: MediaQuery.of(context).size.width,
//               child: const SiteList(),
//             ),
//           ),
//           const Center(child: Text('Tab 2 Content')),
//           const Center(child: Text('Tab 3 Content')),
//         ],
//       ),
//     );
//   }
// }

// class SiteList extends StatelessWidget {
//   const SiteList({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return ListView.separated(
//       // itemCount: SiteData.siteData.length,
//       separatorBuilder: (context, index) => const SizedBox(height: 10),
//       itemBuilder: (context, index) {
//         final siteData = SiteData.siteData[index];
//         return Card(
//           elevation: 1.0,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(10.0),
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               ImageContainer(
//                 imageUrl: siteData.image,
//                 width: MediaQuery.of(context).size.width * 0.20,
//                 height: MediaQuery.of(context).size.height * 0.1,
//               ),
//               const SizedBox(width: RSizes.md),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           siteData.name,
//                           style: const TextStyle(
//                             fontSize: 18.0,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         Row(
//                           children: [
//                             const Icon(
//                               Icons.star,
//                               color: Colors.yellow,
//                             ),
//                             const SizedBox(width: 4.0),
//                           ],
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 8.0),
//                     Text(
//                       siteData.location,
//                       style: TextStyle(
//                         fontSize: 14.0,
//                         color: Colors.grey[600],
//                       ),
//                     ),
//                     const SizedBox(height: 10.0),
//                     Row(
//                       children: [
//                         Icon(
//                           Icons.hotel,
//                           color: Colors.grey[600],
//                           size: 20,
//                         ),
//                         const SizedBox(width: 2.0),
//                         const SizedBox(width: 8.0),
//                         Icon(
//                           Icons.bathtub,
//                           color: Colors.grey[600],
//                           size: 20,
//                         ),
//                         const SizedBox(width: 2.0),
//                         const SizedBox(width: 10.0),
//                         Text(
//                           '\u20B9 ${siteData.price}/month',
//                           style: const TextStyle(
//                             fontSize: 14.0,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.blue,
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 16.0),
//                     ElevatedButton(
//                       onPressed: () {},
//                       child: const Padding(
//                         padding: EdgeInsets.symmetric(horizontal: 10),
//                         child: Text('E-Receipt'),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }
