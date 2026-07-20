import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';

class PdfDownloader {
  /// Download PDF and return local file path
  static Future<String?> downloadPrescriptionPdf(String url) async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final filePath =
          "${dir.path}/prescription_${DateTime.now().millisecondsSinceEpoch}.pdf";

      final dio = Dio();

      final response = await dio.get(
        url,
        options: Options(
          responseType: ResponseType.bytes,
          followRedirects: false,
          validateStatus: (status) => status! < 500,
        ),
      );

      final file = File(filePath);
      await file.writeAsBytes(response.data);

      log("📄 PDF Downloaded Successfully!");
      log("📥 Saved at: $filePath");

      return filePath;
    } catch (e) {
      log("❌ Error downloading PDF: $e");
      return null;
    }
  }
}
