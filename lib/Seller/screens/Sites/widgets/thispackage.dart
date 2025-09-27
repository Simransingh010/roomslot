// import 'package:flutter/material.dart';

// import 'package:hill_quest/utils/constants/sizes.dart';
// import 'package:provider/provider.dart';

// class ThisPackage extends StatelessWidget {
//   static const routeName = '/PackageFinalScreen';

//   @override
//   Widget build(BuildContext context) {
//     final isDarkMode = Theme.of(context).brightness == Brightness.dark;
//     final secondCartProvider = Provider.of<CustomPackageProvider>(context);
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           '   Custom Package',
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             letterSpacing: 0.4,
//             fontSize: RSizes.fontSizeLg,
//           ),
//         ),
//         centerTitle: true,
//         elevation: 0,
//         backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
//       ),
//       body: secondCartProvider.secondCartItems.isEmpty
//           ? Center(
//               child: Text(
//                 'No items added yet',
//                 style: TextStyle(
//                   fontSize: 18,
//                   color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
//                 ),
//               ),
//             )
//           : ListView.separated(
//               padding: EdgeInsets.all(16),
//               itemCount: secondCartProvider.secondCartItems.length,
//               itemBuilder: (context, index) {
//                 final item = secondCartProvider.secondCartItems[index];
//                 return Container(
//                   decoration: BoxDecoration(
//                     color: Theme.of(context).cardColor,
//                     borderRadius: BorderRadius.circular(12),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.grey.withOpacity(0.3),
//                         blurRadius: 4,
//                         offset: Offset(0, 2),
//                       ),
//                     ],
//                   ),
//                   child: ListTile(
//                     leading: ClipRRect(
//                       borderRadius: BorderRadius.circular(8),
//                       child: Image.network(
//                         item.image,
//                         width: 60,
//                         height: 60,
//                         fit: BoxFit.cover,
//                       ),
//                     ),
//                     title: Text(
//                       item.name,
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     subtitle: Text(
//                       'Price: ₹${item.price.toStringAsFixed(2)}',
//                       style: TextStyle(),
//                     ),
//                     trailing: GradientButton(
//                       onPressed: () {
//                         secondCartProvider.removeFromSecondCart(item);
//                       },
//                       text: 'Remove',
//                     ),
//                   ),
//                 );
//               },
//               separatorBuilder: (context, index) => SizedBox(height: 16),
//             ),
//       bottomNavigationBar: secondCartProvider.secondCartItems.isNotEmpty
//           ? Container(
//               padding: EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: Colors.transparent,
//                 borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(20),
//                   topRight: Radius.circular(20),
//                 ),
//               ),
//               child: GradientButton(
//                 onPressed: () {
//                   _publishPackage(context);
//                 },
//                 text: 'Publish your Package',
//               ),
//             )
//           : null,
//     );
//   }

//   void _publishPackage(BuildContext context) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text('Your package has been published'),
//         duration: Duration(seconds: 2),
//       ),
//     );

//     // Navigate to home screen after a short delay to show the message
//     Future.delayed(Duration(seconds: 2), () {
//       Navigator.of(context).pushNamedAndRemoveUntil(
//         '/HomeScreen',
//         (Route<dynamic> route) => false,
//       );
//     });
//   }
// }

// class GradientButton extends StatelessWidget {
//   final VoidCallback onPressed;
//   final String text;

//   GradientButton({required this.onPressed, required this.text});

//   @override
//   Widget build(BuildContext context) {
//     final isDarkMode = Theme.of(context).brightness == Brightness.dark;
//     return Container(
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: isDarkMode
//               ? [Colors.blue[700]!, Colors.blue[900]!]
//               : [Colors.blue, Colors.blue[400]!],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: ElevatedButton(
//         onPressed: onPressed,
//         style: ElevatedButton.styleFrom(
//           backgroundColor: Colors.transparent,
//           shadowColor: Colors.transparent,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(20),
//           ),
//         ),
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 8),
//           child: Text(
//             text,
//             style: TextStyle(
//               color: Colors.white,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
