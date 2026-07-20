import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:http/http.dart' as http;

class ImagePreviewScreen extends StatelessWidget {
  final String imageUrl;
  final String fileName;

  const ImagePreviewScreen({
    super.key,
    required this.imageUrl,
    required this.fileName,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.zero,
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Stack(
          children: [
            // Full Screen Image
            InteractiveViewer(
              panEnabled: true,
              boundaryMargin: EdgeInsets.all(20),
              minScale: 0.5,
              maxScale: 4.0,
              child: Center(
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.black,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.error, color: Colors.white, size: 50),
                            SizedBox(height: 16),
                            Text(
                              'Failed to load image',
                              style: TextStyle(color: Colors.white, fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      color: Colors.black,
                      child: Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                              loadingProgress.expectedTotalBytes!
                              : null,
                          color: Colors.white,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            // Top Bar with Close Button
            Positioned(
              top: MediaQuery.of(context).padding.top + 10,
              right: 16,
              child: CircleAvatar(
                backgroundColor: Colors.black54,
                radius: 20,
                child: IconButton(
                  icon: Icon(Icons.close, color: Colors.white, size: 20),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),

            // Bottom Bar with Download Button
            Positioned(
              bottom: MediaQuery.of(context).padding.bottom + 20,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(25),
                        onTap: () => _downloadImage(context, imageUrl, fileName),
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.download, color: Colors.white, size: 20),
                              SizedBox(width: 8),
                              Text(
                                'Download',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Download Image Function
  Future<void> _downloadImage(BuildContext context, String imageUrl, String fileName) async {
    try {
      // Check storage permission
      PermissionStatus status = await Permission.storage.status;

      if (!status.isGranted) {
        status = await Permission.storage.request();
        if (!status.isGranted) {
          await Fluttertoast.cancel();
          Fluttertoast.showToast(
            msg: "Storage permission is required to download images",
            toastLength: Toast.LENGTH_LONG,
          );
          await openAppSettings();
          return;
        }
      }

      // For Android 10+, request manage external storage permission
      if (Platform.isAndroid) {
        final androidInfo = await DeviceInfoPlugin().androidInfo;
        if (androidInfo.version.sdkInt >= 29) {
          status = await Permission.manageExternalStorage.status;
          if (!status.isGranted) {
            status = await Permission.manageExternalStorage.request();
            if (!status.isGranted) {
              await Fluttertoast.cancel();
              Fluttertoast.showToast(
                msg: "Manage external storage permission is required",
                toastLength: Toast.LENGTH_LONG,
              );
              await openAppSettings();
              return;
            }
          }
        }
      }

      // Show downloading indicator
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          content: Row(
            children: [
              CircularProgressIndicator(),
              SizedBox(width: 16),
              Text("Downloading..."),
            ],
          ),
        ),
      );

      // Download the image
      final http.Response response = await http.get(Uri.parse(imageUrl));

      if (response.statusCode == 200) {
        Directory? directory;
        String folderName = "DoutorFacil";

        // Get the appropriate download directory based on platform
        if (Platform.isAndroid) {
          // For Android, use the Downloads directory
          directory = await getExternalStorageDirectory();
          if (directory != null) {
            // Navigate to Downloads folder
            List<String> paths = directory.path.split('/');
            String newPath = '';
            for (int x = 1; x < paths.length; x++) {
              String folder = paths[x];
              if (folder != "Android") {
                newPath += '/$folder';
              } else {
                break;
              }
            }
            newPath = '$newPath/Download/$folderName';
            directory = Directory(newPath);
          }
        } else if (Platform.isIOS) {
          // For iOS, use documents directory (more reliable)
          directory = await getApplicationDocumentsDirectory();
          directory = Directory('${directory.path}/$folderName');
        }

        // If directory is still null, fallback to application documents directory
        directory ??= await getApplicationDocumentsDirectory();

        // Create DoutorFacil folder if it doesn't exist
        if (!await directory.exists()) {
          await directory.create(recursive: true);
        }

        // Generate file name
        final String fileExtension = _getFileExtension(imageUrl);
        final String finalFileName = '${_sanitizeFileName(fileName)}_${DateTime.now().millisecondsSinceEpoch}.$fileExtension';
        final filePath = '${directory.path}/$finalFileName';

        // Save the file
        final File file = File(filePath);
        await file.writeAsBytes(response.bodyBytes);

        // Close loading dialog
        Navigator.pop(context);

        // Close image preview
        Navigator.pop(context);

        // Show success message
        await Fluttertoast.cancel();

        String successMessage = Platform.isAndroid
            ? "Image saved to Downloads/DoutorFacil folder"
            : "Image saved to DoutorFacil folder";

        Fluttertoast.showToast(
          msg: successMessage,
          toastLength: Toast.LENGTH_LONG,
          backgroundColor: Colors.green,
          textColor: Colors.white,
        );

        print("Image saved at: $filePath");

        // Optional: For iOS, you might want to save to photos gallery
        if (Platform.isIOS) {
          // You can use the image_gallery_saver package for iOS
          // await ImageGallerySaver.saveFile(filePath);
        }
      } else {
        Navigator.pop(context); // Close loading dialog
        await Fluttertoast.cancel();
        Fluttertoast.showToast(
          msg: "Failed to download image: ${response.statusCode}",
          toastLength: Toast.LENGTH_LONG,
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
      }
    } catch (e) {
      Navigator.pop(context); // Close loading dialog
      print("Download error: $e");
      await Fluttertoast.cancel();
      Fluttertoast.showToast(
        msg: "Download failed: ${e.toString()}",
        toastLength: Toast.LENGTH_LONG,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
    }
  }

// Helper function to get file extension
  String _getFileExtension(String url) {
    try {
      final uri = Uri.parse(url);
      final path = uri.path;
      final extension = path.split('.').last.toLowerCase();

      // Validate extension
      if (['jpg', 'jpeg', 'png', 'gif', 'webp'].contains(extension)) {
        return extension;
      }

      // Default to jpg if extension is not recognized
      return 'jpg';
    } catch (e) {
      return 'jpg';
    }
  }

// Helper function to sanitize file name
  String _sanitizeFileName(String name) {
    return name.replaceAll(RegExp(r'[^\w\s-]'), '').replaceAll(RegExp(r'[-\s]+'), '_');
  }
}