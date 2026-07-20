import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:weslley_brito/constants/app_constants.dart';
import 'package:weslley_brito/helpers/di.dart';
import 'package:weslley_brito/helpers/toast.dart';
import 'package:weslley_brito/networks/api_acess.dart';
import 'package:weslley_brito/networks/models/MessageData.dart';
import 'download_and_give_path_pdf.dart';  // PdfDownloader class

class WebLaunch extends StatefulWidget {
  final String link;

  const WebLaunch({super.key, required this.link});

  @override
  State<WebLaunch> createState() => _WebLaunchState();
}

class _WebLaunchState extends State<WebLaunch> {
  late final WebViewController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    final url = widget.link;

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) {
            setState(() => _isLoading = true);
          },
          onPageFinished: (_) {
            setState(() => _isLoading = false);
          },
          onNavigationRequest: (NavigationRequest request) {
            log('Navigating to: ${request.url}');

            if (_isPrescriptionUrl(request.url)) {
              log('📄 Prescription PDF detected: ${request.url}');

              // Download PDF here
              PdfDownloader.downloadPrescriptionPdf(request.url.toString())
                  .then((filePath) async {
                if (filePath != null) {
                  log("📥 Downloaded File Path: $filePath");

                    try  {
                      final xFile = XFile(filePath);
                    final   consultantId= appData.read(kKeyConsultantId);

                      bool response = await doctorChatRxObj.sendMessage(MessageData(
                        consultationId: consultantId ,
                        receiverId: "",
                        file: xFile,
                        patientMemberId: "",
                      ));

                      if(response){
                        log(">>>>>>>>>>>>>>. send success pdf");
                        Navigator.pop(context, filePath);
                        ToastUtil.showLongToast("send success");
                      }

                      return response != null;
                    } catch (e) {
                      print("Error sending file message: $e");
                      return false;
                    }





                }
              });

              return NavigationDecision.prevent;
            }

            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(url));
  }

  bool _isPrescriptionUrl(String url) {
    return url.contains('privatepdf-dev.s3.sa-east-1.amazonaws.com/Prescricao/')
        || url.contains('.pdf')
        || url.contains('Prescricao/');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Generate Prescription'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_isLoading)
            const Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }
}
