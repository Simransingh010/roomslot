import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hill_quest/Customer/features/authentication/screens/AddSiteScreen/screens/AddListing/LedAddListing.dart';
import 'package:hill_quest/Customer/features/authentication/screens/AddSiteScreen/widgets/addSite_next_button.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';


class LedUploadScreen extends StatefulWidget {
  @override
  _LedUploadScreenState createState() => _LedUploadScreenState();
}

class _LedUploadScreenState extends State<LedUploadScreen>
    with TickerProviderStateMixin {
  List<File> _mediaFiles = [];
  TabController? _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      setState(() {
        _mediaFiles.add(File(pickedFile.path));
      });
    }
  }

  Future<void> _pickVideo(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickVideo(source: source);

    if (pickedFile != null) {
      setState(() {
        _mediaFiles.add(File(pickedFile.path));
      });
    }
  }

  void _showPicker(BuildContext context, bool isVideo) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: Icon(Icons.photo_library),
                title: Text('Photo Library'),
                onTap: () {
                  if (isVideo) {
                    _pickVideo(ImageSource.gallery);
                  } else {
                    _pickImage(ImageSource.gallery);
                  }
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: Icon(Icons.photo_camera),
                title: Text('Camera'),
                onTap: () {
                  if (isVideo) {
                    _pickVideo(ImageSource.camera);
                  } else {
                    _pickImage(ImageSource.camera);
                  }
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        iconTheme: IconThemeData(color: Colors.black),
        title: Center(
            child: Text(
          'Upload Media',
          style: TextStyle(fontSize: RSizes.md + 1),
        )),
        bottom: TabBar(
          labelColor: Colors.blue,
          indicatorColor: Colors.blue,
          controller: _tabController,
          tabs: [
            Tab(
              text: 'Images',
            ),
            Tab(text: 'Videos'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildMediaGridView(false), // Images tab
          _buildMediaGridView(true), // Videos tab
        ],
      ),
    );
  }

  Widget _buildMediaGridView(bool isVideo) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.07,
            width: MediaQuery.of(context).size.width * 0.3,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.blue.shade800,
                    Colors.blue.shade200,
                  ],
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
                onPressed: () => _showPicker(context, isVideo),
                child: Text(
                  isVideo ? 'Upload Videos' : 'Upload Images',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: MediaQuery.of(context).size.height * 0.02),
        Expanded(
          child: _mediaFiles.isEmpty
              ? Center(child: Text('No media selected.'))
              : GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 4.0,
                    mainAxisSpacing: 4.0,
                  ),
                  itemCount: _mediaFiles.length,
                  itemBuilder: (context, index) {
                    File file = _mediaFiles[index];
                    String fileType = file.path.split('.').last;
                    if (isVideo) {
                      if (fileType == 'mp4' || fileType == 'avi') {
                        return VideoPlayerWidget(file: file);
                      } else {
                        return Container(); // Placeholder for non-video files in video tab
                      }
                    } else {
                      if (fileType == 'mp4' || fileType == 'avi') {
                        return Container(); // Placeholder for video files in image tab
                      } else {
                        return Image.file(file);
                      }
                    }
                  },
                ),
        ),
        Container(
          margin: EdgeInsets.only(top: 0, bottom: 14, right: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              //  AddSiteScreen()
              AddsiteNextButton(
                nextWidgetBuilder: (context) => LedAddListing(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class VideoPlayerWidget extends StatefulWidget {
  final File file;

  VideoPlayerWidget({required this.file});

  @override
  _VideoPlayerWidgetState createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.file(widget.file)
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
      });
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _controller.value.isInitialized
        ? AspectRatio(
            aspectRatio: _controller.value.aspectRatio,
            child: VideoPlayer(_controller),
          )
        : Center(child: CircularProgressIndicator());
  }
}

// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';

// class Upload extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: LedUploadScreen(),
//     );
//   }
// }

// class LedUploadScreen extends StatefulWidget {
//   @override
//   _LedUploadScreenState createState() => _LedUploadScreenState();
// }

// class _LedUploadScreenState extends State<LedUploadScreen> {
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
//         title: Text('Upload Images'),
//       ),
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           ElevatedButton(
//             onPressed: () => _showPicker(context),
//             child: Text('Upload Images'),
//           ),
//           Expanded(
//             child: GridView.builder(
//               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 3,
//                 crossAxisSpacing: 4.0,
//                 mainAxisSpacing: 4.0,
//               ),
//               itemCount: _imageFiles.length,
//               itemBuilder: (context, index) {
//                 return Image.file(_imageFiles[index]);
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';

// class Upload extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: LedUploadScreen(),
//     );
//   }
// }

// class LedUploadScreen extends StatefulWidget {
//   @override
//   _LedUploadScreenState createState() => _LedUploadScreenState();
// }

// class _LedUploadScreenState extends State<LedUploadScreen> {
//   List<File> _imageFiles = [];

//   Future<void> _pickImages() async {
//     final picker = ImagePicker();
//     final pickedFiles = await picker.pickMultiImage();

//     if (pickedFiles != null) {
//       setState(() {
//         _imageFiles = pickedFiles.map((file) => File(file.path)).toList();
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Upload Images'),
//       ),
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           ElevatedButton(
//             onPressed: _pickImages,
//             child: Text('Upload Images'),
//           ),
//           Expanded(
//             child: GridView.builder(
//               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 3,
//                 crossAxisSpacing: 4.0,
//                 mainAxisSpacing: 4.0,
//               ),
//               itemCount: _imageFiles.length,
//               itemBuilder: (context, index) {
//                 return Image.file(_imageFiles[index]);
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // import 'dart:io';

// // import 'package:flutter/material.dart';
// // import 'package:image_picker/image_picker.dart';

// // // void main() {
// // // runApp(const MyApp());
// // // }

// // class UpLoad extends StatelessWidget {
// // const UpLoad({super.key});

// // @override
// // Widget build(BuildContext context) {
// // 	return MaterialApp(
// // 	theme: ThemeData(primaryColor: Colors.green),
// // 	home: const GalleryAccess(),
// // 	debugShowCheckedModeBanner: false,
// // 	);
// // }
// // }

// // class GalleryAccess extends StatefulWidget {
// // const GalleryAccess({super.key});

// // @override
// // State<GalleryAccess> createState() => _GalleryAccessState();
// // }

// // class _GalleryAccessState extends State<GalleryAccess> {
// // File? galleryFile;
// // final picker = ImagePicker();
// // @override
// // Widget build(BuildContext context) {
// // 	//display image selected from gallery

// // 	return Scaffold(
// // 	appBar: AppBar(
// // 		title: const Text('Gallery and Camera Access'),
// // 		backgroundColor: Colors.green,
// // 		actions: const [],
// // 	),
// // 	body: Builder(
// // 		builder: (BuildContext context) {
// // 		return Center(
// // 			child: Column(
// // 			mainAxisAlignment: MainAxisAlignment.center,
// // 			children: [
// // 				ElevatedButton(
// // 				style: ButtonStyle(
// // 					backgroundColor: MaterialStateProperty.all(Colors.green)),
// // 				child: const Text('Select Image from Gallery and Camera'),
// // 				onPressed: () {
// // 					_showPicker(context: context);
// // 				},
// // 				),
// // 				const SizedBox(
// // 				height: 20,
// // 				),
// // 				SizedBox(
// // 				height: 200.0,
// // 				width: 300.0,
// // 				child: galleryFile == null
// // 					? const Center(child: Text('Sorry nothing selected!!'))
// // 					: Center(child: Image.file(galleryFile!)),
// // 				),
// // 				const Padding(
// // 				padding: EdgeInsets.symmetric(vertical: 18.0),
// // 				child: Text(
// // 					"GFG",
// // 					textScaleFactor: 3,
// // 					style: TextStyle(color: Colors.green),
// // 				),
// // 				)
// // 			],
// // 			),
// // 		);
// // 		},
// // 	),
// // 	);
// // }

// // void _showPicker({
// // 	required BuildContext context,
// // }) {
// // 	showModalBottomSheet(
// // 	context: context,
// // 	builder: (BuildContext context) {
// // 		return SafeArea(
// // 		child: Wrap(
// // 			children: <Widget>[
// // 			ListTile(
// // 				leading: const Icon(Icons.photo_library),
// // 				title: const Text('Photo Library'),
// // 				onTap: () {
// // 				getImage(ImageSource.gallery);
// // 				Navigator.of(context).pop();
// // 				},
// // 			),
// // 			ListTile(
// // 				leading: const Icon(Icons.photo_camera),
// // 				title: const Text('Camera'),
// // 				onTap: () {
// // 				getImage(ImageSource.camera);
// // 				Navigator.of(context).pop();
// // 				},
// // 			),
// // 			],
// // 		),
// // 		);
// // 	},
// // 	);
// // }

// // Future getImage(
// // 	ImageSource img,
// // ) async {
// // 	final pickedFile = await picker.pickImage(source: img);
// // 	XFile? xfilePick = pickedFile;
// // 	setState(
// // 	() {
// // 		if (xfilePick != null) {
// // 		galleryFile = File(pickedFile!.path);
// // 		} else {
// // 		ScaffoldMessenger.of(context).showSnackBar(// is this context <<<
// // 			const SnackBar(content: Text('Nothing is selected')));
// // 		}
// // 	},
// // 	);
// // }
// // }

// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';

// class PhotoUploadButton extends StatefulWidget {
//   @override
//   _PhotoUploadButtonState createState() => _PhotoUploadButtonState();
// }

// class _PhotoUploadButtonState extends State<PhotoUploadButton> {
//   final ImagePicker _picker = ImagePicker();
//   XFile? _imageFile;

//   Future<void> _pickImage() async {
//     final pickedFile = await _picker.pickImage(source: ImageSource.gallery);

//     setState(() {
//       _imageFile = pickedFile;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         SizedBox(
//           height: MediaQuery.of(context).size.height * 0.15,
//           width: MediaQuery.of(context).size.width * 0.3,
//           child: DecoratedBox(
//             decoration: BoxDecoration(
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
//             child: ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 shadowColor: Colors.transparent,
//                 backgroundColor: Colors.transparent,
//               ),
//               onPressed: _pickImage,
//               child: _imageFile == null
//                   ? Text('Upload Photo')
//                   : Image.file(File(_imageFile!.path)),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// class PhotoUploadButton extends StatefulWidget {
//   @override
//   _PhotoUploadButtonState createState() => _PhotoUploadButtonState();
// }

// class _PhotoUploadButtonState extends State<PhotoUploadButton> {
//   final ImagePicker _picker = ImagePicker();
//   XFile? _imageFile;

//   Future<void> _pickImage() async {
//     final pickedFile = await _picker.pickImage(source: ImageSource.gallery);

//     setState(() {
//       _imageFile = pickedFile;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         SizedBox(
//           height: MediaQuery.of(context).size.height*0.15,
//           width: MediaQuery.of(context).size.width * 0.3,
//           child: DecoratedBox(
//             decoration: BoxDecoration(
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
//             child: ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 shadowColor: Colors.transparent,
//                 backgroundColor: Colors.transparent,
//                 // foregroundColor: Colors.transparent,s
//               ),
//               onPressed: _pickImage,
//               child: _imageFile == null
//                   ? Text('Upload Photo')
//                   : Image.file(File(_imageFile!.path)),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
