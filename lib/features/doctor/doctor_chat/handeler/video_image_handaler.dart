// video_image_handaler.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:path_provider/path_provider.dart';

class VideoImageHandler {
  final ImagePicker _picker = ImagePicker();

  // Singleton
  static final VideoImageHandler _instance = VideoImageHandler._internal();
  factory VideoImageHandler() => _instance;
  VideoImageHandler._internal();

  // Save image to permanent app directory
  Future<File> _saveImageToAppDir(File tempFile) async {
    try {
      final appDir = await getApplicationDocumentsDirectory();
      final fileName = 'chat_img_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final savedFile = await tempFile.copy('${appDir.path}/$fileName');
      print("Image saved permanently: ${savedFile.path}");
      return savedFile;
    } catch (e) {
      print("Error saving image: $e");
      return tempFile; // fallback
    }
  }

  Future<File?> pickImageFromCamera() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );
      if (image != null) {
        final tempFile = File(image.path);
        return await _saveImageToAppDir(tempFile);
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Failed to capture image");
    }
    return null;
  }

  Future<File?> pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );
      if (image != null) {
        final tempFile = File(image.path);
        return await _saveImageToAppDir(tempFile);
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Failed to select image");
    }
    return null;
  }

  void showImageSourceDialog(
      BuildContext context, {
        required Function(File) onImageSelected,
      }) {
    final navigator = Navigator.of(context);

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) {
        return Container(
          margin: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
                ),
                child: Row(
                  children: [
                    Icon(Icons.camera_alt, color: Colors.blue),
                    SizedBox(width: 12),
                    Text("Choose Image Source", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),

              ListTile(
                leading: Icon(Icons.camera_alt, color: Colors.blue),
                title: Text("Take Photo"),
                onTap: () async {
                  navigator.pop();
                  final image = await pickImageFromCamera();
                  if (image != null && context.mounted) {
                    onImageSelected(image);
                  }
                },
              ),

              ListTile(
                leading: Icon(Icons.photo_library, color: Colors.green),
                title: Text("Choose from Gallery"),
                onTap: () async {
                  navigator.pop();
                  final image = await pickImageFromGallery();
                  if (image != null && context.mounted) {
                    onImageSelected(image);
                  }
                },
              ),

              Container(
                margin: EdgeInsets.all(16),
                child: ElevatedButton(
                  onPressed: () => navigator.pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade100,
                    foregroundColor: Colors.grey.shade700,
                  ),
                  child: Text("Cancel"),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}