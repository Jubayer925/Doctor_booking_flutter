
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:image_picker/image_picker.dart';

class MessageData {
  final String consultationId;
  final String receiverId;
  final String? message;
  final XFile? file;
  final String patientMemberId;

  MessageData({
    required this.consultationId,
    required this.receiverId,
    this.message,
    this.file,
    required this.patientMemberId,
  });

  Future<FormData> toFormData() async {
    final formData = FormData.fromMap({
      'consultation_id': consultationId,
      'receiver_id': receiverId,
      'message': message,
      'patient_member_id': patientMemberId,
    });

    // Add file if provided
    if (file != null) {
      final fileName = file!.path.split('/').last;
      final fileExtension = fileName.split('.').last;

      formData.files.add(MapEntry(
        'file',
        await MultipartFile.fromFile(
          file!.path,
          filename: fileName,
          contentType: MediaType('application', fileExtension),
        ),
      ));
    }

    return formData;
  }

  Map<String, dynamic> toJson() {
    return {
      'consultation_id': consultationId,
      'receiver_id': receiverId,
      'message': message,
      'file': file?.path,
      'patient_member_id': patientMemberId,
    };
  }
}