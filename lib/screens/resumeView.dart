import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';

class ResumePdfView extends StatelessWidget {
  final String filePath;
  const ResumePdfView({super.key, required this.filePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resume')),
        body: PDFView(filePath: filePath)

    );
  }
}