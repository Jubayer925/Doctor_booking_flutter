// document_file_handler.dart
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:flutter/material.dart';

class DocumentFileHandler {
  // Singleton pattern
  static final DocumentFileHandler _instance = DocumentFileHandler._internal();
  factory DocumentFileHandler() => _instance;
  DocumentFileHandler._internal();

  // Pick document file
  Future<Map<String, dynamic>?> pickDocument() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx', 'txt'],
        allowMultiple: false,
      );

      if (result != null && result.files.single.path != null) {
        final file = result.files.single;
        final filePath = file.path!;
        final fileName = file.name;
        final fileExtension = fileName.split('.').last.toLowerCase();

        String fileType;
        if (fileExtension == 'pdf') {
          fileType = 'pdf';
        } else if (['doc', 'docx'].contains(fileExtension)) {
          fileType = 'word';
        } else if (fileExtension == 'txt') {
          fileType = 'text';
        } else {
          fileType = 'file';
        }

        return {
          'file': File(filePath),
          'name': fileName,
          'type': fileType,
          'extension': fileExtension,
        };
      }
      return null;
    } catch (e) {
      print("Error picking document: $e");
      Fluttertoast.showToast(msg: "Failed to select document");
      return null;
    }
  }

  // Get document color for UI
  Color getDocumentColor(String? documentType) {
    switch (documentType) {
      case 'pdf': return Colors.deepPurple;
      case 'word': return Colors.blue.shade400;
      case 'text': return Colors.green.shade400;
      default: return Colors.grey.shade400;
    }
  }

  // Get document icon for UI
  IconData getDocumentIcon(String? documentType) {
    switch (documentType) {
      case 'pdf': return Icons.picture_as_pdf;
      case 'word': return Icons.description;
      case 'text': return Icons.text_snippet;
      default: return Icons.insert_drive_file;
    }
  }

  // Validate file size (optional)
  Future<bool> validateFileSize(File file, {double maxSizeMB = 10}) async {
    try {
      final stat = await file.stat();
      final sizeInMB = stat.size / (1024 * 1024);

      if (sizeInMB > maxSizeMB) {
        Fluttertoast.showToast(msg: "File size must be less than ${maxSizeMB}MB");
        return false;
      }
      return true;
    } catch (e) {
      print("Error validating file size: $e");
      return false;
    }
  }
}