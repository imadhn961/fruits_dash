import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CustomImageContainer extends StatefulWidget {
  const CustomImageContainer({super.key, required this.onImageSelected});
  final ValueChanged<File?> onImageSelected;
  @override
  State<CustomImageContainer> createState() => _CustomImageContainerState();
}

class _CustomImageContainerState extends State<CustomImageContainer> {
  bool isLoading = false;
  File? imageFile;
  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: isLoading,
      child: Column(
        children: [
          if (imageFile != null)
            Align(
              alignment: Alignment.topRight,
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.red,
                ),
                child: IconButton(
                  onPressed: () {
                    setState(() {
                      imageFile = null;
                    });
                    widget.onImageSelected(null);
                  },
                  icon: const Icon(Icons.close, color: Colors.white),
                  iconSize: 20,
                  constraints: const BoxConstraints(
                    minHeight: 36,
                    minWidth: 36,
                  ),
                ),
              ),
            ),
          GestureDetector(
            onTap: () async {
              setState(() {
                isLoading = true;
              });
              final ImagePicker picker = ImagePicker();
              final XFile? image = await picker.pickImage(
                source: ImageSource.gallery,
              );
              if (image != null) {
                imageFile = File(image.path);
              } else {
                print("User canceled image picking");
              }
              widget.onImageSelected(imageFile);
              setState(() {
                isLoading = false;
              });
            },
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.grey),
              ),
              child: imageFile != null
                  ? Image.file(imageFile!, fit: BoxFit.cover)
                  : Center(child: Icon(Icons.image_outlined, size: 180)),
            ),
          ),
        ],
      ),
    );
  }
}
