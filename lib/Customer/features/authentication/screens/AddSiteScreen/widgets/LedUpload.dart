import 'package:flutter/material.dart';
import 'package:hill_quest/Customer/features/authentication/screens/AddSiteScreen/widgets/LedUploadScreen.dart';
// import 'package:hill_quest/Customer/features/authentication/screens/AddSiteScreen/widgets/photoLedUpload.dart';

class LedUpload extends StatefulWidget {
  const LedUpload({super.key});

  @override
  State<LedUpload> createState() => _LedUploadState();
}

class _LedUploadState extends State<LedUpload> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: MediaQuery.sizeOf(context).width,
            height: MediaQuery.sizeOf(context).height,
            child: LedUploadScreen(),
          ),
        ],
      ),
    );
  }
}

// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';

// class LedUpload extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: LedUploadImageScreen(),
//     );
//   }
// }

// class LedUploadImageScreen extends StatefulWidget {
//   @override
//   _LedUploadImageScreenState createState() => _LedUploadImageScreenState();
// }

// class _LedUploadImageScreenState extends State<LedUploadImageScreen> {
//   List<File> _imageFiles = [];

//   Future<void> _pickImage(ImageSource source) async {
//     final picker = ImagePicker();
//     final pickedFile = await picker.pickImage(source: source);

//     if (pickedFile != null) {
//       setState(() {
//         _imageFiles.add(File(pickedFile.path));
//       });
//     }
//   }

//   void _showPicker(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       builder: (BuildContext context) {
//         return SafeArea(
//           child: Wrap(
//             children: <Widget>[
//               ListTile(
//                 leading: Icon(Icons.photo_library),
//                 title: Text('Photo Library'),
//                 onTap: () {
//                   _pickImage(ImageSource.gallery);
//                   Navigator.of(context).pop();
//                 },
//               ),
//               ListTile(
//                 leading: Icon(Icons.photo_camera),
//                 title: Text('Camera'),
//                 onTap: () {
//                   _pickImage(ImageSource.camera);
//                   Navigator.of(context).pop();
//                 },
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('LedUpload Images'),
//       ),
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           ElevatedButton(
//             onPressed: () => _showPicker(context),
//             child: Text('LedUpload Images'),
//           ),
//           Expanded(
//             child: _imageFiles.isEmpty
//                 ? Center(child: Text('No images selected.'))
//                 : GridView.builder(
//                     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                       crossAxisCount: 3,
//                       crossAxisSpacing: 4.0,
//                       mainAxisSpacing: 4.0,
//                     ),
//                     itemCount: _imageFiles.length,
//                     itemBuilder: (context, index) {
//                       return Image.file(_imageFiles[index]);
//                     },
//                   ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // import 'dart:io';

// // import 'package:flutter/material.dart';
// // import 'package:image_picker/image_picker.dart';

// // class LedUpload extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       home: LedUploadImageScreen(),
// //     );
// //   }
// // }

// // class LedUploadImageScreen extends StatefulWidget {
// //   @override
// //   _LedUploadImageScreenState createState() => _LedUploadImageScreenState();
// // }

// // class _LedUploadImageScreenState extends State<LedUploadImageScreen> {
// //   List<File> _imageFiles = [];

// //   Future<void> _pickImage(ImageSource source) async {
// //     final picker = ImagePicker();
// //     final pickedFile = await picker.pickImage(source: source);

// //     if (pickedFile != null) {
// //       setState(() {
// //         _imageFiles.add(File(pickedFile.path));
// //       });
// //     }
// //   }

// //   void _showPicker(BuildContext context) {
// //     showModalBottomSheet(
// //       context: context,
// //       builder: (BuildContext context) {
// //         return SafeArea(
// //           child: Wrap(
// //             children: <Widget>[
// //               ListTile(
// //                 leading: Icon(Icons.photo_library),
// //                 title: Text('Photo Library'),
// //                 onTap: () {
// //                   _pickImage(ImageSource.gallery);
// //                   Navigator.of(context).pop();
// //                 },
// //               ),
// //               ListTile(
// //                 leading: Icon(Icons.photo_camera),
// //                 title: Text('Camera'),
// //                 onTap: () {
// //                   _pickImage(ImageSource.camera);
// //                   Navigator.of(context).pop();
// //                 },
// //               ),
// //             ],
// //           ),
// //         );
// //       },
// //     );
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text('LedUpload Images'),
// //       ),
// //       body: Column(
// //         crossAxisAlignment: CrossAxisAlignment.stretch,
// //         children: [
// //           ElevatedButton(
// //             onPressed: () => _showPicker(context),
// //             child: Text('LedUpload Images'),
// //           ),
// //           Expanded(
// //             child: GridView.builder(
// //               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
// //                 crossAxisCount: 3,
// //                 crossAxisSpacing: 4.0,
// //                 mainAxisSpacing: 4.0,
// //               ),
// //               itemCount: _imageFiles.length,
// //               itemBuilder: (context, index) {
// //                 return Image.file(_imageFiles[index]);
// //               },
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // import 'dart:io';

// // import 'package:flutter/material.dart';
// // import 'package:image_picker/image_picker.dart';

// // class LedUpload extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       home: LedUploadImageScreen(),
// //     );
// //   }
// // }

// // class LedUploadImageScreen extends StatefulWidget {
// //   @override
// //   _LedUploadImageScreenState createState() => _LedUploadImageScreenState();
// // }

// // class _LedUploadImageScreenState extends State<LedUploadImageScreen> {
// //   List<File> _imageFiles = [];

// //   Future<void> _pickImages() async {
// //     final picker = ImagePicker();
// //     final pickedFiles = await picker.pickMultiImage();

// //     if (pickedFiles != null) {
// //       setState(() {
// //         _imageFiles = pickedFiles.map((file) => File(file.path)).toList();
// //       });
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text('LedUpload Images'),
// //       ),
// //       body: Column(
// //         crossAxisAlignment: CrossAxisAlignment.stretch,
// //         children: [
// //           ElevatedButton(
// //             onPressed: _pickImages,
// //             child: Text('LedUpload Images'),
// //           ),
// //           Expanded(
// //             child: GridView.builder(
// //               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
// //                 crossAxisCount: 3,
// //                 crossAxisSpacing: 4.0,
// //                 mainAxisSpacing: 4.0,
// //               ),
// //               itemCount: _imageFiles.length,
// //               itemBuilder: (context, index) {
// //                 return Image.file(_imageFiles[index]);
// //               },
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // import 'dart:io';

// // // import 'package:flutter/material.dart';
// // // import 'package:image_picker/image_picker.dart';

// // // // void main() {
// // // // runApp(const MyApp());
// // // // }

// // // class LedUpload extends StatelessWidget {
// // // const LedUpload({super.key});

// // // @override
// // // Widget build(BuildContext context) {
// // // 	return MaterialApp(
// // // 	theme: ThemeData(primaryColor: Colors.green),
// // // 	home: const GalleryAccess(),
// // // 	debugShowCheckedModeBanner: false,
// // // 	);
// // // }
// // // }

// // // class GalleryAccess extends StatefulWidget {
// // // const GalleryAccess({super.key});

// // // @override
// // // State<GalleryAccess> createState() => _GalleryAccessState();
// // // }

// // // class _GalleryAccessState extends State<GalleryAccess> {
// // // File? galleryFile;
// // // final picker = ImagePicker();
// // // @override
// // // Widget build(BuildContext context) {
// // // 	//display image selected from gallery

// // // 	return Scaffold(
// // // 	appBar: AppBar(
// // // 		title: const Text('Gallery and Camera Access'),
// // // 		backgroundColor: Colors.green,
// // // 		actions: const [],
// // // 	),
// // // 	body: Builder(
// // // 		builder: (BuildContext context) {
// // // 		return Center(
// // // 			child: Column(
// // // 			mainAxisAlignment: MainAxisAlignment.center,
// // // 			children: [
// // // 				ElevatedButton(
// // // 				style: ButtonStyle(
// // // 					backgroundColor: MaterialStateProperty.all(Colors.green)),
// // // 				child: const Text('Select Image from Gallery and Camera'),
// // // 				onPressed: () {
// // // 					_showPicker(context: context);
// // // 				},
// // // 				),
// // // 				const SizedBox(
// // // 				height: 20,
// // // 				),
// // // 				SizedBox(
// // // 				height: 200.0,
// // // 				width: 300.0,
// // // 				child: galleryFile == null
// // // 					? const Center(child: Text('Sorry nothing selected!!'))
// // // 					: Center(child: Image.file(galleryFile!)),
// // // 				),
// // // 				const Padding(
// // // 				padding: EdgeInsets.symmetric(vertical: 18.0),
// // // 				child: Text(
// // // 					"GFG",
// // // 					textScaleFactor: 3,
// // // 					style: TextStyle(color: Colors.green),
// // // 				),
// // // 				)
// // // 			],
// // // 			),
// // // 		);
// // // 		},
// // // 	),
// // // 	);
// // // }

// // // void _showPicker({
// // // 	required BuildContext context,
// // // }) {
// // // 	showModalBottomSheet(
// // // 	context: context,
// // // 	builder: (BuildContext context) {
// // // 		return SafeArea(
// // // 		child: Wrap(
// // // 			children: <Widget>[
// // // 			ListTile(
// // // 				leading: const Icon(Icons.photo_library),
// // // 				title: const Text('Photo Library'),
// // // 				onTap: () {
// // // 				getImage(ImageSource.gallery);
// // // 				Navigator.of(context).pop();
// // // 				},
// // // 			),
// // // 			ListTile(
// // // 				leading: const Icon(Icons.photo_camera),
// // // 				title: const Text('Camera'),
// // // 				onTap: () {
// // // 				getImage(ImageSource.camera);
// // // 				Navigator.of(context).pop();
// // // 				},
// // // 			),
// // // 			],
// // // 		),
// // // 		);
// // // 	},
// // // 	);
// // // }

// // // Future getImage(
// // // 	ImageSource img,
// // // ) async {
// // // 	final pickedFile = await picker.pickImage(source: img);
// // // 	XFile? xfilePick = pickedFile;
// // // 	setState(
// // // 	() {
// // // 		if (xfilePick != null) {
// // // 		galleryFile = File(pickedFile!.path);
// // // 		} else {
// // // 		ScaffoldMessenger.of(context).showSnackBar(// is this context <<<
// // // 			const SnackBar(content: Text('Nothing is selected')));
// // // 		}
// // // 	},
// // // 	);
// // // }
// // // }
