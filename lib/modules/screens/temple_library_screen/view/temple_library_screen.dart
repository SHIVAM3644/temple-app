import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:temple_app/Common/commonTextstyle.dart';
import 'package:temple_app/Livedarshan_screen/live_darshan_screen.dart';
import 'package:temple_app/Screens/Music.dart';
import 'package:temple_app/modules/Scriptures/View/scriptures.dart';

class TempleLibraryScreen extends StatelessWidget {
  const TempleLibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Spiritual Library",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            searchTemples(context),
            SizedBox(
              height: 85, // Fixed height for the horizontal list
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 4,
                itemBuilder: (context, index) {
                  // Define your category items with image paths
                  final List<Map<String, dynamic>> categories = [
                    {
                      'title': 'Panchang',
                      'image': 'assets/calendar 1.png',
                      // Replace with your actual image path
                    },
                    {'title': 'Festival', 'image': 'assets/dil.png'},
                    {'title': 'Scriptures', 'image': 'assets/ved.png'},
                    {'title': 'Music', 'image': 'assets/mus.png'},
                  ];

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 13.0),
                    child: _buildCategoryItem(
                      categories[index]['title'],
                      categories[index]['image'],
                    ),
                  );
                },
              ),
            ),
            // SizedBox(height: 10,),
            SizedBox(height: 10),

            bigContainer(context),
            SizedBox(height: 14),

            Padding(
              padding: const EdgeInsets.only(left: 22.0, right: 22),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Scriptures",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Scripturescreen(),
                        ),
                      );
                    },
                    child: Text(
                      "View more",
                      style: TextStyle(
                        color: Color(0xFFFF6F27),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 9),

            scriptCont(context),
            SizedBox(height: 9),

            Padding(
              padding: const EdgeInsets.only(left: 22.0, right: 22),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Devotional Music",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Music()),
                      );
                    },
                    child: Text(
                      "View more",
                      style: TextStyle(
                        color: Color(0xFFFF6F27),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            devMusic(),
          ],
        ),
      ),
    );
  }
}

Widget searchTemples(BuildContext context) {
  return Row(
    children: [
      Padding(
        padding: const EdgeInsets.only(bottom: 16, left: 16, top: 5, right: 8),
        child: Container(
          height: 42,
          width: 310,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: const Color.fromARGB(255, 187, 190, 193),
              width: 0.5,
            ),
          ),
          child: Row(
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 20),
                child: Icon(
                  Icons.search, // Using Material Icons instead of FontAwesome
                  size: 20,
                  color: Color.fromARGB(255, 187, 190, 193),
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 250, // Reduced width to account for padding and icon
                child: TextFormField(
                  decoration: const InputDecoration(
                    hintText: 'Search for temples, deities, locations',
                    hintStyle: TextStyle(
                      color: Color.fromARGB(255, 187, 190, 193),
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.only(
                      bottom: 12,
                    ), // Better vertical alignment
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => KashiDarshanScreen()),
            );
          },
          child: Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              border: Border.all(color: Color(0xFFFF6F27), width: 1),
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: ClipOval(
              child: Padding(
                padding: const EdgeInsets.all(8.0), // Adjust if needed
                child: Image.asset(
                  'assets/images/equalizer-fill.png',
                  color: Color(0xFFFF6F27),
                  filterQuality: FilterQuality.high, // Path to your image asset
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ),
      ),
    ],
  );
}

Widget _buildCategoryItem(String title, String imagePath) {
  return Column(
    children: [
      Material(
        elevation: 2,
        borderRadius: BorderRadius.circular(10),
        shadowColor: Colors.yellow.shade300,
        child: Container(
          width: 85,
          height: 80,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: LinearGradient(
              colors: [
                Color(0xFFFFA535).withOpacity(0.02),
                Color(0xFFFF785A).withOpacity(0.02),
              ],
            ),
            //color: Color(0xFFFFA535).withOpacity(.05),
            // boxShadow: [
            //   BoxShadow(
            //     // offset: Offset(0,5),
            //     color: Color(0xFFFFA535).withOpacity(.1),
            //     blurRadius: 4,
            //     spreadRadius: 0,
            //     offset: Offset(6, 6)
            //   ),
            // ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    imagePath,
                    width: 65, // Slightly smaller image to make space
                    height: 50,
                    fit: BoxFit.contain,
                    filterQuality: FilterQuality.high,
                  ),
                  // SizedBox(height: 2,),
                  // Small spacing
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.black,
                      fontWeight:
                          FontWeight.w600, // Better visibility on gradient
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ],
  );
}

Widget bigContainer(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.only(left: 10, right: 10),
    child: Container(
      height: 95,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        image: DecorationImage(
          image: AssetImage('assets/image.png'), // Replace with your image path
          fit: BoxFit.cover,
        ),
      ),
    ),
  );
}

// Widget scriptContainer() {
//   return Padding(
//     padding: const EdgeInsets.only(left: 10),
//     child: Stack(
//       children: [
//         SizedBox(
//           width: 190,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Container(
//                 height: 132,
//                 width: 190,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.only(
//                     topLeft: Radius.circular(6),
//                     topRight: Radius.circular(6),
//                   ),
//                 ),
//                 // child: Image.asset("assets/images/gita 1.png"),
//               ),
//               SizedBox(height: 8),
//               Padding(
//                 padding: const EdgeInsets.only(left: 8),
//                 child: Container(
//                   child: Text(
//                     "Bhagwat Gita-Chapter 1",
//                     style: TextStyle(fontWeight: FontWeight.bold),
//                   ),
//                 ),
//               ),
//               SizedBox(height: 4),
//               Padding(
//                 padding: const EdgeInsets.only(left: 8.0),
//                 child: Container(child: Text("Category: Puranas")),
//               ),
//               SizedBox(height: 5),
//               Container(
//                 width: 190,
//                 height: 36,
//                 decoration: const BoxDecoration(
//                   color: Color.fromARGB(
//                     255,
//                     255,
//                     237,
//                     218,
//                   ), // Fixed color code (added extra '3')

//                   borderRadius: BorderRadius.only(
//                     bottomLeft: Radius.circular(10),
//                     bottomRight: Radius.circular(10),
//                   ),
//                 ),
//                 child: Center(
//                   child: Container(
//                     decoration: BoxDecoration(),
//                     child: Text(
//                       "Download",
//                       style: GoogleFonts.inter(
//                         fontSize: 16,
//                         color: Color(0xFFFF6F27),
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//         Positioned(
//           top: 2,
//           left: 0,
//           child: Container(
//             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.only(
//                 bottomRight: Radius.circular(6),
//                 topLeft: Radius.circular(6),
//               ),
//             ),
//             child: Row(
//               children: [
//                 Image.asset("assets/images/global-fill.png"),
//                 const SizedBox(width: 3),
//                 const Text(
//                   "Sanskrit | English | Hindi",
//                   style: TextStyle(
//                     fontFamily: 'Inter',
//                     fontSize: 10, // Added Inter font
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ],
//     ),
//   );
// }

Widget scriptCont(BuildContext context) {
  return HorizontalList(
    itemCount: 5,
    itemBuilder: (context, index) {
      return SizedBox(
        height: 225,
        width: 188,
        child: Stack(
          children: [
            Container(
              width: 188,
              height: 225,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFF6C6C6C33).withOpacity(.2),
                    blurRadius: 3.9,
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 132,
                    width: 190,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(6),
                        topRight: Radius.circular(6),
                      ),
                    ),
                    child: Image.asset("assets/gita.png"),
                  ),
                  SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Container(
                      color: Colors.white,
                      child: Text(
                        "Bhagwat Gita-Chapter 1",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  SizedBox(height: 4),
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Container(
                      color: Colors.white,
                      child: Text("Category: Puranas"),
                    ),
                  ),
                  SizedBox(height: 5),
                  Container(
                    height: 36,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFFFFA535).withOpacity(0.1),
                          Color(0xFFFF785A).withOpacity(0.1),
                        ],
                      ),

                      //color: Color.fromARGB(255, 248, 241, 247), // Fixed color code (added extra '3')
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(6),
                        bottomRight: Radius.circular(6),
                      ),
                    ),
                    child: Center(
                      child: Container(
                        decoration: BoxDecoration(),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              "assets/download-2-line.png",
                              height: 12,
                              width: 12,
                              color: Color(0xFFFF6F27),
                            ),
                            SizedBox(width: 5),
                            Text(
                              "Download",
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                color: Color(0xFFFF6F27),
                                fontWeight: FontWeight.bold,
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
            Positioned(
              top: 2,
              left: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(6),
                    topLeft: Radius.circular(6),
                  ),
                ),
                child: Row(
                  children: [
                    Image.asset("assets/global-fill.png"),
                    const SizedBox(width: 3),
                    const Text(
                      "Sanskrit | English | Hindi",
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 10, // Added Inter font
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}

Widget devMusic() {
  return SizedBox(
    height: 140,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) {
        return Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(width: 1, color: Colors.black12),
                ),
                width: 136,
                height: 148,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 136,
                      height: 96,
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(12),
                          topLeft: Radius.circular(12),
                        ),
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: AssetImage("assets/shiv.png"),
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(left: 5, top: 8),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 10),
                            child: Text(
                              "Mahadev's Trance",
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 10),
                            child: Text(
                              "Rudra Rhythm",
                              style: TextStyle(
                                fontSize: 10,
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
              top: 85,
              left: 110,
              child: Container(
                height: 25,
                width: 25,
                decoration: BoxDecoration(
                  color: CommonTextStyle.orangecolor,
                  shape: BoxShape.circle,
                  border: Border.all(width: 2, color: Colors.white),
                ),
                child: Center(
                  child: Image.asset(
                    'assets/images/play-large-fill.png',
                    height: 15,
                    width: 15,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    ),
  );
}

Widget iconz() {
  return Container(
    height: 40,
    width: 40,
    decoration: BoxDecoration(
      color: Colors.orange, // Change if needed
      shape: BoxShape.circle, // To make it a perfect circle
    ),
    child: Icon(
      Icons.tune, // This icon looks similar to the sliders in the image
      color: Colors.white,
      size: 20, // Adjust as needed
    ),
  );
}
