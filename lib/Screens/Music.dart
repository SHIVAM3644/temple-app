import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:temple_app/Components/DummyData.dart';

class Music extends StatefulWidget {
  const Music({super.key});

  @override
  State<Music> createState() => _MusicState();
}

class _MusicState extends State<Music> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.white,
        title: Text(
          "Devotional Music",
          style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 20),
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
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(left: 15),
              height: 100,
              child: ListView.separated(
                separatorBuilder: (context, index) {
                  return const SizedBox(width: 18);
                },
                itemCount: DummyDataList.explore.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  var Music = DummyData.music[index];
                  return Column(
                    children: [
                      CircleAvatar(
                        radius: 26,
                        backgroundImage: NetworkImage(Music.image),
                      ),
                      Text(
                        Music.title,
                        style: GoogleFonts.inter(
                          color: Color(0xFF505864),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            Container(
              margin: const EdgeInsets.only(left: 15, right: 15),
              child: GridView.builder(
                shrinkWrap: true,
                itemCount: 8,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 20,
                  crossAxisCount: 2,
                ),
                itemBuilder: (context, index) {
                  var list = Data.list[index];
                  return Stack(
                    children: [
                      Material(
                        elevation: 3,
                        borderRadius: BorderRadius.circular(12),
                        shadowColor: Colors.grey.shade200,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(width: 1, color: Colors.black12),
                          ),
                          width: 180,
                          height: 175,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 180,
                                height: 115,
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.only(
                                    topRight: Radius.circular(12),
                                    topLeft: Radius.circular(12),
                                  ),
                                  image: DecorationImage(
                                    fit: BoxFit.cover,
                                    image: NetworkImage(list.image),
                                  ),
                                ),
                              ),
                              Container(
                                color: Colors.white,
                                margin: const EdgeInsets.only(left: 5, top: 7),
                                child: const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(left: 5),
                                      child: Text(
                                        "Mahadev's Trance",
                                        style: TextStyle(fontSize: 15),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(left: 5),
                                      child: Text(
                                        "Rudra Rhythm",
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        top: 105,
                        left: 135,
                        child: Container(
                          height: 25,
                          width: 25,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF6F27),
                            shape: BoxShape.circle,
                            border: Border.all(width: 2, color: Colors.white),
                          ),
                          child: Center(
                            child: Image.asset(
                              'assets/images/play-large-fill.png',
                              color: Colors.white,
                              width: 14,
                              height: 14,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
