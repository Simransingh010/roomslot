import 'package:flutter/material.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Site%20Data%20Screen/widgets/fullscreen.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
// import 'full_screen_image_screen.dart'; // Import the FullScreenImageScreen

class GalleryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text('Gallery', style: TextStyle(fontSize: RSizes.md + 3)),
        ),
      ),
      body: GridView.builder(
        padding: EdgeInsets.all(10.0),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // Number of columns in the grid
          crossAxisSpacing: 10.0,
          mainAxisSpacing: 10.0,
        ),
        itemCount: 10, // Number of images
        itemBuilder: (context, index) {
          final imagePath =
              'assets/images/galleryView/img$index.jpeg'; // Image path
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      FullScreenImageScreen(imagePath: imagePath),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(imagePath), // Replace with your image paths
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          );
        },
      ),
    );
  }
}
