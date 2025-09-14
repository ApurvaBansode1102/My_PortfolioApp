import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:savi/screens/resumeView.dart';
import 'package:permission_handler/permission_handler.dart';

class DownloadController extends GetxController {
  var isDownloading = false.obs;
  var downloadProgress = 0.0.obs;

  Future<void> resumeDownload() async {
    isDownloading.value = true;
    downloadProgress.value = 0.0;

    try {
      // ✅ Direct Google Drive link
      String url =
          'https://drive.google.com/uc?export=download&id=1k-5Q_OyeddkESO_1NNFqTFJcBE7f66WA';

      // // ✅ Request storage permission
      // if (await Permission.storage.request().isDenied) {
      //   Get.snackbar('Permission Denied', 'Storage permission is required');
      //   isDownloading.value = false;
      //   return;
      // }

      // ✅ Save to Downloads folder
      Directory downloadsDir = Directory('/storage/emulated/0/Download');
      String savePath = '${downloadsDir.path}/resume.pdf';

      await Dio().download(
        url,
        savePath,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            downloadProgress.value = received / total;
          }
        },
      );

      Get.snackbar(
        'Success',
        'Resume saved to Downloads',
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.teal,
        mainButton: TextButton(
          child: const Text(
            'Open',
            style: TextStyle(color: Colors.white),
          ),
          onPressed: () {
            Get.to(() => ResumePdfView(filePath: savePath));
          },
        ),
      );
    } catch (e) {
      Get.snackbar('Error', 'Failed to download resume', backgroundColor: Colors.red,colorText: Colors.white,);
    } finally {
      isDownloading.value = false;
    }
  }
}
