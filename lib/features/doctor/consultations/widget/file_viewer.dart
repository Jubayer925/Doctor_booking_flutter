import 'dart:io';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:open_file/open_file.dart';

class FilePreviewDialog {
  static void show({
    required BuildContext context,
    required String fileUrl,
    String? fileName,
    double dialogHeight = 0.8,
    EdgeInsets insetPadding = const EdgeInsets.all(20),
  }) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: insetPadding,
          child: Container(
            width: double.infinity,
            height: MediaQuery.of(context).size.height * dialogHeight,
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        fileName ?? _getFileName(fileUrl),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // File Content
                Expanded(
                  child: _buildFileContent(context, fileUrl),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static Widget _buildFileContent(BuildContext context, String fileUrl) {
    final lowerCaseUrl = fileUrl.toLowerCase();

    if (lowerCaseUrl.endsWith('.png') ||
        lowerCaseUrl.endsWith('.jpg') ||
        lowerCaseUrl.endsWith('.jpeg') ||
        lowerCaseUrl.endsWith('.webp') ||
        lowerCaseUrl.endsWith('.gif')) {
      return InteractiveViewer(
        panEnabled: true,
        minScale: 0.5,
        maxScale: 3.0,
        child: Image.network(
          fileUrl,
          fit: BoxFit.contain,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Center(
              child: CircularProgressIndicator(
                value: loadingProgress.expectedTotalBytes != null
                    ? loadingProgress.cumulativeBytesLoaded /
                    loadingProgress.expectedTotalBytes!
                    : null,
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) => const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error, color: Colors.red, size: 48),
                SizedBox(height: 8),
                Text('Failed to load image'),
              ],
            ),
          ),
        ),
      );
    } else if (lowerCaseUrl.endsWith('.pdf')) {
      return Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.grey.shade200,
            child: Row(
              children: [
                const Icon(Icons.picture_as_pdf, color: Colors.red),
                const SizedBox(width: 8),
                const Text('PDF Document'),
                const Spacer(),
                ElevatedButton(
                  onPressed: () => downloadAndOpenPdf(context, fileUrl),
                  child: const Text('Open PDF'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Expanded(
            child: Center(
              child: Text(
                'PDF preview not available\nTap "Open PDF" to view in external app',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ),
        ],
      );
    } else {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.insert_drive_file, size: 48, color: Colors.grey),
            SizedBox(height: 8),
            Text('File preview not available'),
          ],
        ),
      );
    }
  }

  static String _getFileName(String url) {
    try {
      return url.split('/').last;
    } catch (e) {
      return 'File Preview';
    }
  }

  static Future<void> downloadAndOpenPdf(BuildContext context, String url) async {
    try {
      // Show loading indicator
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Row(
            children: [
              CircularProgressIndicator.adaptive(),
              SizedBox(width: 12),
              Text('Downloading PDF...'),
            ],
          ),
          duration: Duration(seconds: 30),
        ),
      );

      final dir = await getTemporaryDirectory();
      final filePath = '${dir.path}/${url.split('/').last}';
      final file = File(filePath);

      if (!file.existsSync()) {
        final response = await Dio().get(
          url,
          options: Options(
            responseType: ResponseType.bytes,
            receiveTimeout: const Duration(seconds: 30),
          ),
        );
        await file.writeAsBytes(response.data);
      }

      // Close snackbar
      ScaffoldMessenger.of(context).hideCurrentSnackBar();

      // Open file
      final result = await OpenFile.open(filePath);

      if (result.type != ResultType.done) {
        _showErrorSnackBar(context, 'Could not open PDF file');
      }
    } catch (e) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      _showErrorSnackBar(context, 'Failed to download PDF: $e');
    }
  }

  static void _showErrorSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }
}