import 'package:flutter/material.dart';
import 'package:hill_quest/Customer/features/authentication/screens/AddSiteScreen/widgets/photoUpload.dart';

class Upload extends StatefulWidget {
  final String itemId;
  final String itemType;

  const Upload({
    Key? key,
    required this.itemId,
    required this.itemType,
  }) : super(key: key);

  @override
  State<Upload> createState() => _UploadState();
}

class _UploadState extends State<Upload> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            child: UploadMediaScreen(
              itemId: widget.itemId,
              itemType: widget.itemType,
            ),
          ),
        ],
      ),
    );
  }
}