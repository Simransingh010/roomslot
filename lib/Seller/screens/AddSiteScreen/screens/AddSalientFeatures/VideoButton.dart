// import 'dart:typed_data';

// import 'package:flutter/material.dart';
// import 'package:multi_image_picker/multi_image_picker.dart';

// class VideoUploadButton extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(

//       child: SizedBox(
//         child: DecoratedBox(
//              decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   Colors.blue.shade800,
//                   Colors.blue.shade200,
//                 ],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//               borderRadius: BorderRadius.circular(8.0),
//             ),
//           child: ElevatedButton(
//             style: ElevatedButton.styleFrom(
//                 shadowColor: Colors.transparent,
//                 backgroundColor: Colors.transparent,
//                 // foregroundColor: Colors.transparent,s
//               ),
//             onPressed: () async {
//               List<Asset> resultList = [];
//               try {
//                 resultList = await MultiImagePicker.pickImages(
//                   maxImages: 10, // Allow selecting an unlimited number of videos
//                   enableCamera: false, // Disable the camera option
//                   selectedAssets: [],
//                   materialOptions: MaterialOptions(
//                     actionBarTitle: "Select Videos", // Title of the selection screen
//                     allViewTitle: "All Videos", // Title of the screen showing all videos
//                     startInAllView: true, // Start the selection screen with all videos
//                   ),
//                 );
//               } on Exception catch (e) {
//                 print(e.toString());
//               }

//               // Process the selected videos (e.g., upload to server)
//               if (resultList != null && resultList.isNotEmpty) {
//                 // Handle the selected videos
//                 for (var asset in resultList) {
//                   // Retrieve the video data
//                   ByteData byteData = await asset.getByteData();
//                   List<int> videoBytes = byteData.buffer.asUint8List();

//                   // Handle the video bytes (e.g., upload to server)
//                   // Example:
//                   // uploadVideo(videoBytes);
//                 }
//               } else {
//                 // No videos selected
//               }
//             },
//             child: Text('Upload Videos'),
//           ),
//         ),
//       ),
//     );
//   }
// }
