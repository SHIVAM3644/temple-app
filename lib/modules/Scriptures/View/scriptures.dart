import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:path_provider/path_provider.dart';
import 'package:temple_app/Common/commonTextstyle.dart';
import 'package:temple_app/modules/Scriptures/View/pdfview.dart';

class Scripturescreen extends StatelessWidget {
  const Scripturescreen({super.key});

  @override
  Widget build(BuildContext context) {
    final String pdfUrl = 'https://ncert.nic.in/textbook/pdf/jeff101.pdf';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        leadingWidth: 21,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back,
            color: Color.fromARGB(255, 16, 24, 40),
            size: 21,
          ),
        ),
        title: const Text(
          "Scriptures",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color: Color.fromARGB(255, 16, 24, 40),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15.0),
            child: Container(
              height: 39,
              width: 91,

              decoration: BoxDecoration(
                border: Border.all(color: Color.fromARGB(255, 234, 236, 240)),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(width: 10),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 3.0),
                    child: Icon(
                      Icons.filter_list,
                      size: 15,
                      weight: 11,
                      fill: 1,
                      color: Color.fromARGB(255, 52, 64, 84),
                    ),
                  ),
                  SizedBox(width: 9),
                  Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Text(
                      "Filters",
                      style: GoogleFonts.inter(
                        color: Color.fromARGB(255, 52, 64, 84),
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ), // Updated to Inter
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: booksContainer(context, pdfUrl),
    );
  }
}

Widget booksContainer(BuildContext context, String pdfUrl) {
  return SizedBox(
    height: MediaQuery.of(context).size.height,
    width: MediaQuery.of(context).size.width,
    child: ListView.builder(
      padding: EdgeInsets.all(0),
      itemCount: 5,
      itemBuilder: (context, index) {
        return BookItem(pdfUrl: pdfUrl);
      },
    ),
  );
}

class BookItem extends StatefulWidget {
  final String pdfUrl;

  const BookItem({super.key, required this.pdfUrl});

  @override
  State<BookItem> createState() => _BookItemState();
}

class _BookItemState extends State<BookItem> {
  double _progress = 0.0;
  bool _isDownloading = false;

  Future<void> downloadPdf() async {
    setState(() {
      _isDownloading = true;
      _progress = 0.0;
    });

    final dir = await getApplicationDocumentsDirectory();
    final filePath =
        "${dir.path}/downloaded_${DateTime.now().millisecondsSinceEpoch}.pdf";
    final file = File(filePath);
    Dio dio = Dio();

    try {
      await dio.download(
        widget.pdfUrl,
        file.path,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            setState(() {
              _progress = received / total;
            });
          }
        },
      );

      setState(() {
        _isDownloading = false;
      });

      if (mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => PDFViewScreen(path: file.path)),
        );
      }
    } catch (e) {
      setState(() {
        _isDownloading = false;
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Download failed: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 15, top: 12),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          boxShadow: [
            BoxShadow(
              color: Colors.grey,
              spreadRadius: 0,
              blurRadius: 2.5,
              blurStyle: BlurStyle.outer,
              offset: Offset(0, 0.2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.9,
              height: MediaQuery.of(context).size.height * 0.144,
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(6),
                  topLeft: Radius.circular(6),
                ),
                child: Image.asset(
                  'assets/images/oldbook.png',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.009),
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Text(
                'Bhagavad Gita - Chapter 1',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color.fromARGB(255, 16, 24, 40),
                ),
              ),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.003),
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Row(
                children: [
                  Text(
                    'Category: Puranas',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Color.fromARGB(255, 102, 112, 133),
                    ),
                  ),
                  Spacer(),
                  Row(
                    children: [
                      SizedBox(
                        height: 12,
                        width: 12,
                        child: Image.asset(
                          'assets/images/global-fill.png',
                          color: CommonTextStyle.orangecolor,
                        ),
                      ),
                      SizedBox(width: 1),
                      Text(
                        'Sanskrit | English | Hindi',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Color.fromARGB(255, 102, 112, 133),
                        ),
                      ),
                      SizedBox(width: 5),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.006),
            GestureDetector(
              onTap: _isDownloading ? null : downloadPdf,
              child: Container(
                height: MediaQuery.of(context).size.height * 0.0455,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(6),
                    bottomRight: Radius.circular(6),
                  ),
                  gradient: LinearGradient(
                    colors: [
                      Color.fromRGBO(255, 165, 53, 0.05),
                      Color.fromRGBO(255, 120, 90, 0.05),
                    ],
                  ),
                ),
                child: Center(
                  child:
                      _isDownloading
                          ? Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                height: 16,
                                width: 16,
                                child: CircularProgressIndicator(
                                  value: _progress,
                                  strokeWidth: 2,
                                  color: Color.fromARGB(255, 255, 111, 39),
                                ),
                              ),
                              SizedBox(width: 8),
                              Text(
                                "${(_progress * 100).toStringAsFixed(0)}%",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Color.fromARGB(255, 255, 111, 39),
                                ),
                              ),
                            ],
                          )
                          : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                height: 14,
                                width: 14,
                                child: Image.asset(
                                  'assets/images/download-2-line.png',
                                  color: CommonTextStyle.orangecolor,
                                ),
                              ),
                              SizedBox(width: 2),
                              Text(
                                'Download',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Color.fromARGB(255, 255, 111, 39),
                                ),
                              ),
                            ],
                          ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
