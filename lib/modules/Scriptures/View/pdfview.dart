import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:temple_app/Common/commonTextstyle.dart';

class PDFViewScreen extends StatefulWidget {
  final String path;
  PDFViewScreen({required this.path});

  @override
  _PDFViewScreenState createState() => _PDFViewScreenState();
}

class _PDFViewScreenState extends State<PDFViewScreen> {
  bool isReady = false;
  int pages = 0;
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    print(currentPage);
    return Scaffold(
      appBar: AppBar(title: Text("PDF Viewer")),
      body: Stack(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: PDFView(
              fitPolicy: FitPolicy.BOTH,
              filePath: widget.path,

              enableSwipe: true,
              fitEachPage: true,
              swipeHorizontal: false,
              autoSpacing: true,
              pageFling: true,
              onRender: (_pages) {
                setState(() {
                  pages = _pages!;
                  isReady = true;
                });
              },
              onPageChanged: (page, total) {
                setState(() {
                  currentPage = page!;
                });
              },
            ),
          ),
          Positioned(
            left: MediaQuery.of(context).size.width * 0.5,
            top: MediaQuery.of(context).size.height * 0.8,
            child: Text(
              (currentPage + 1).toString(),
              style: CommonTextStyle.s16w600.copyWith(
                color: CommonTextStyle.darkbluecolor,
              ),
            ),
          ),
          !isReady ? Center(child: CircularProgressIndicator()) : Container(),
        ],
      ),
    );
  }
}
