
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:easy_pdf_viewer/easy_pdf_viewer.dart';
import 'package:flutter/material.dart';

class PdfDisplay extends StatefulWidget {
  final String url;
  const PdfDisplay({super.key,required this.url});

  @override
  State<PdfDisplay> createState() => _PdfDisplayState(url);
}

class _PdfDisplayState extends State<PdfDisplay> {
  String? url;
  _PdfDisplayState(this.url);
  PDFDocument? document;

  initializePdf() async{
    document = await PDFDocument.fromURL(url!);
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    initializePdf();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:const MediumText(text: "PDF Viewer"),
        centerTitle : true
      ),

     body:document == null ? ThemeHelper().pageLoader() : PDFViewer(document: document!)
    );
  }
}