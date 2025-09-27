import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hill_quest/Customer/bloc/base_bloc.dart';
import 'package:hill_quest/Customer/features/authentication/screens/AddSiteScreen/widgets/upload_next_button.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import 'package:hill_quest/data/remote_service/models/request_models/upload_media_request_model.dart';
import 'dart:convert';
import 'package:flutter_image_compress/flutter_image_compress.dart';

// Main widget for the Upload Image and Video Screen
class UploadMediaScreen extends StatefulWidget {
  final String itemId;
  final String itemType;

  const UploadMediaScreen({
    Key? key,
    required this.itemId,
    required this.itemType,
  }) : super(key: key);

  @override
  _UploadMediaScreenState createState() => _UploadMediaScreenState();
}

// State class for managing media upload screen
class _UploadMediaScreenState extends State<UploadMediaScreen>
    with TickerProviderStateMixin {
  final BaseBloc _uploadBloc = BaseBloc();
  List<File> _imageFiles = []; // List to hold image files
  List<File> _videoFiles = []; // List to hold video files
  TabController? _tabController; // Controller for tab switching

  @override
  void initState() {
    super.initState();
    _tabController =
        TabController(length: 2, vsync: this); // Initialize TabController
    // Add initial event if needed
    // _uploadBloc.add(InitialUploadEvent());
  }

  @override
  void dispose() {
    _tabController?.dispose(); // Dispose TabController to free resources
    _uploadBloc.close();
    super.dispose();
  }

  // Method to pick images from camera or gallery
  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      File imageFile = File(pickedFile.path);

      // Compress the image
      final compressedFile = await compressImage(imageFile);

      _uploadSingleMedia(compressedFile, isVideo: false);
    }
  }

  // Method to compress image
  Future<File> compressImage(File file) async {
    final filePath = file.absolute.path;
    final lastIndex = filePath.lastIndexOf(RegExp(r'.png|.jpg'));
    final splitted = filePath.substring(0, lastIndex);
    final outPath = "${splitted}_compressed${filePath.substring(lastIndex)}";

    var result = await FlutterImageCompress.compressAndGetFile(
      file.absolute.path,
      outPath,
      quality: 75, // Adjust this value between 70-80 for desired compression
    );

    return File(result!.path);
  }

  // Method to pick videos from camera or gallery
  Future<void> _pickVideo(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickVideo(source: source);

    if (pickedFile != null) {
      File videoFile = File(pickedFile.path);
      _uploadSingleMedia(videoFile, isVideo: true);
    }
  }

  // Method to upload a single media file
  void _uploadSingleMedia(File file, {required bool isVideo}) {
    UploadMediaRequestModel requestModel = UploadMediaRequestModel(
      itemId: widget.itemId,
      itemType: widget.itemType,
      relatedImages: jsonEncode([file.path]), // Encode as JSON string
    );

    _uploadBloc.add(UploadMediaEvents(uploadMediaRequestModel: requestModel));

    // Show loading indicator
    setState(() {
      if (isVideo) {
        _videoFiles.add(file);
      } else {
        _imageFiles.add(file);
      }
    });
  }

  // Method to show picker dialog for images or videos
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
                    _pickVideo(ImageSource.gallery); // Pick video from gallery
                  } else {
                    _pickImage(ImageSource.gallery); // Pick image from gallery
                  }
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: Icon(Icons.photo_camera),
                title: Text('Camera'),
                onTap: () {
                  if (isVideo) {
                    _pickVideo(ImageSource.camera); // Pick video from camera
                  } else {
                    _pickImage(ImageSource.camera); // Pick image from camera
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

  // Method to show a SnackBar with a message
  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.check_circle_outline, color: Colors.white),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: Colors.blue.shade800,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        duration: Duration(seconds: 3),
      ),
    );
  }

  void _uploadMedia() {
    List<String> allMediaPaths = [
      ..._imageFiles.map((file) => file.path),
      ..._videoFiles.map((file) => file.path),
    ];

    UploadMediaRequestModel requestModel = UploadMediaRequestModel(
      itemId: widget.itemId,
      itemType: widget.itemType,
      relatedImages: jsonEncode(allMediaPaths),
    );

    _uploadBloc.add(UploadMediaEvents(uploadMediaRequestModel: requestModel));
  }

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);
    return BlocConsumer<BaseBloc, BaseState>(
      bloc: _uploadBloc,
      listener: (context, state) {
        if (state is UploadMediaSuccessState) {
          _showSnackBar('Media uploaded successfully!');
          // Update your UI with the new media
          setState(() {
            // Update _imageFiles or _videoFiles based on the response
            // You might want to replace the local file paths with the URLs from the response
          });
        } else if (state is BaseErrorState) {
          _showSnackBar('Error: ${state.message}');
          // Remove the file from the list if upload failed
          // setState(() {
          //   _imageFiles.removeWhere((file) => file.path == state.data['filePath']);
          //   _videoFiles.removeWhere((file) => file.path == state.data['filePath']);
          // });
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: state is BaseLoadingState
              ? Center(
                  child: CircularProgressIndicator(
                      color: dark ? Colors.white : Colors.blue))
              : TabBarView(
                  controller: _tabController,
                  children: [
                    _buildImageGridView(), // Tab for images
                    _buildVideoGridView(), // Tab for videos
                  ],
                ),
        );
      },
    );
  }

  // Widget to build the image grid view
  Widget _buildImageGridView() {
    final dark = RHelperFunctions.isDarkMode(context);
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
                  colors: dark
                      ? [Colors.blue.shade800, Colors.blue.shade200]
                      : [Colors.blue.shade800, Colors.blue.shade200],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.zero,
                  // margin: EdgeInsets.zero,
                  shadowColor: Colors.transparent,
                  backgroundColor: Colors.transparent,
                ),
                onPressed: () => _showPicker(context, false), // Pick image
                child: Text(
                  'Upload Images',
                  style: TextStyle(color: dark ? Colors.black : Colors.white),
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: MediaQuery.of(context).size.height * 0.02),
        Expanded(
          child: _imageFiles.isEmpty
              ? Center(child: Text('No images selected.'))
              : GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 8.0,
                    mainAxisSpacing: 8.0,
                    childAspectRatio: 0.7, // Adjust the aspect ratio as needed
                  ),
                  itemCount: _imageFiles.length,
                  itemBuilder: (context, index) {
                    File file = _imageFiles[index];

                    return Stack(
                      children: [
                        ClipRRect(
                          borderRadius:
                              BorderRadius.circular(10.0), // Rounded corners
                          child: Container(
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.3),
                                  spreadRadius: 1,
                                  blurRadius: 3,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: ImageWidget(
                                file: file), // Image widget with fullscreen
                          ),
                        ),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                _imageFiles.removeAt(index);
                              });
                              _showSnackBar(
                                  'Image removed successfully!'); // Show success message
                            },
                            child: CircleAvatar(
                              backgroundColor:
                                  (dark ? Colors.white : Colors.black)
                                      .withOpacity(0.5),
                              child: Icon(
                                Icons.close,
                                color: dark ? Colors.black : Colors.white,
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
        ),
        Container(
          margin: EdgeInsets.only(top: 0, bottom: 14, right: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              UploadNextButton(
                itemId: widget.itemId,
                itemType: widget.itemType,
                isEnabled: true, // Always enable the button
                imageCount: _imageFiles.length, // Pass the current image count
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Widget to build the video grid view
  Widget _buildVideoGridView() {
    final dark = RHelperFunctions.isDarkMode(context);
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
                  colors: dark
                      ? [Colors.blue.shade800, Colors.blue.shade200]
                      : [Colors.blue.shade800, Colors.blue.shade200],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shadowColor: Colors.transparent,
                  backgroundColor: Colors.transparent,
                  padding: EdgeInsets.zero,
                ),
                onPressed: () => _showPicker(context, true), // Pick video
                child: Text(
                  'Upload Videos',
                  style: TextStyle(color: dark ? Colors.black : Colors.white),
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: MediaQuery.of(context).size.height * 0.02),
        Expanded(
          child: _videoFiles.isEmpty
              ? Center(child: Text('No videos selected.'))
              : GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 8.0,
                    mainAxisSpacing: 8.0,
                    childAspectRatio: 0.7, // Adjust the aspect ratio as needed
                  ),
                  itemCount: _videoFiles.length,
                  itemBuilder: (context, index) {
                    File file = _videoFiles[index];

                    return Stack(
                      children: [
                        ClipRRect(
                          borderRadius:
                              BorderRadius.circular(10.0), // Rounded corners
                          child: Container(
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.3),
                                  spreadRadius: 1,
                                  blurRadius: 3,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: VideoPlayerWidget(
                                file: file), // Video widget with controls
                          ),
                        ),
                        Positioned(
                          top: 0,
                          right: 20,
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                _videoFiles.removeAt(index);
                              });
                              _showSnackBar(
                                  'Video removed successfully!'); // Show success message
                            },
                            child: CircleAvatar(
                              backgroundColor:
                                  (dark ? Colors.white : Colors.black)
                                      .withOpacity(0.5),
                              child: Icon(
                                Icons.close,
                                color: dark ? Colors.black : Colors.white,
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
        ),
        Container(
          margin: EdgeInsets.only(top: 0, bottom: 14, right: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              UploadNextButton(
                itemId: widget.itemId,
                itemType: widget.itemType,
                isEnabled: true, // Always enable the button
                imageCount: _imageFiles.length, // Pass the current image count
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// Widget for displaying a video with controls
class VideoPlayerWidget extends StatefulWidget {
  final File file;

  VideoPlayerWidget({required this.file});

  @override
  _VideoPlayerWidgetState createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  late VideoPlayerController _controller;
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.file(widget.file)
      ..initialize().then((_) {
        setState(() {});
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    setState(() {
      if (_controller.value.isPlaying) {
        _controller.pause();
      } else {
        _controller.play();
      }
      _isPlaying = _controller.value.isPlaying;
    });
  }

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);
    return _controller.value.isInitialized
        ? GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      FullscreenVideoPlayer(controller: _controller),
                ),
              );
            },
            child: Stack(
              fit: StackFit.expand,
              children: [
                AspectRatio(
                  aspectRatio: _controller.value.aspectRatio,
                  child: VideoPlayer(_controller),
                ),
                Positioned.fill(
                  child: Container(
                    color:
                        (dark ? Colors.white : Colors.black).withOpacity(0.3),
                    child: Center(
                      child: Icon(
                        Icons.play_circle_outline,
                        color: (dark ? Colors.black : Colors.white)
                            .withOpacity(0.7),
                        size: 50,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
        : Center(
            child: CircularProgressIndicator(
                color: dark ? Colors.white : Colors.blue));
  }
}

// Widget for displaying video in fullscreen mode
class FullscreenVideoPlayer extends StatefulWidget {
  final VideoPlayerController controller;

  FullscreenVideoPlayer({required this.controller});

  @override
  _FullscreenVideoPlayerState createState() => _FullscreenVideoPlayerState();
}

class _FullscreenVideoPlayerState extends State<FullscreenVideoPlayer> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller;
    _controller.addListener(() {
      setState(() {}); // Update the UI when the controller changes
    });
  }

  @override
  void dispose() {
    _controller.removeListener(() {});
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return [if (duration.inHours > 0) hours, minutes, seconds].join(':');
  }

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);
    return Scaffold(
      backgroundColor: dark ? Colors.grey.shade900 : Colors.black,
      body: Center(
        child: Stack(
          children: [
            AspectRatio(
              aspectRatio: _controller.value.aspectRatio,
              child: VideoPlayer(_controller),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                color: (dark ? Colors.white : Colors.black).withOpacity(0.5),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    VideoProgressIndicator(
                      _controller,
                      allowScrubbing: true,
                      padding: EdgeInsets.symmetric(vertical: 5.0),
                      colors: VideoProgressColors(
                        playedColor: dark ? Colors.white : Colors.blue,
                        bufferedColor:
                            dark ? Colors.grey.shade600 : Colors.grey,
                        backgroundColor:
                            dark ? Colors.grey.shade800 : Colors.white,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: Icon(
                            _controller.value.isPlaying
                                ? Icons.pause
                                : Icons.play_arrow,
                            color: dark ? Colors.black : Colors.white,
                          ),
                          onPressed: () {
                            setState(() {
                              if (_controller.value.isPlaying) {
                                _controller.pause();
                              } else {
                                _controller.play();
                              }
                            });
                          },
                        ),
                        Text(
                          '${_formatDuration(_controller.value.position)} / ${_formatDuration(_controller.value.duration)}',
                          style: TextStyle(
                              color: dark ? Colors.black : Colors.white),
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.fullscreen_exit,
                            color: dark ? Colors.black : Colors.white,
                          ),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget for displaying an image with fullscreen option
class ImageWidget extends StatelessWidget {
  final File file;

  ImageWidget({required this.file});

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);
    return Stack(
      children: [
        Image.file(
          file,
          fit: BoxFit.cover,
        ),
        Positioned(
          bottom: 10,
          right: 10,
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FullscreenImageViewer(file: file),
                ),
              );
            },
            child: CircleAvatar(
              backgroundColor:
                  (dark ? Colors.white : Colors.black).withOpacity(0.5),
              child: Icon(
                Icons.fullscreen,
                color: dark ? Colors.black : Colors.white,
                size: 20,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// Widget for displaying image in fullscreen mode
class FullscreenImageViewer extends StatelessWidget {
  final File file;

  FullscreenImageViewer({required this.file});

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);
    return Scaffold(
      backgroundColor: dark ? Colors.grey.shade900 : Colors.black,
      body: Stack(
        children: [
          Center(
            child: Image.file(
              file,
              fit: BoxFit.contain,
            ),
          ),
          Positioned(
            top: 40,
            right: 20,
            child: IconButton(
              icon: Icon(
                Icons.close,
                color: dark ? Colors.black : Colors.white,
                size: 30,
              ),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
        ],
      ),
    );
  }
}
