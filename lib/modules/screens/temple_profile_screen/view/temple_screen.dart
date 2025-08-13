import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // Add this import

import 'package:provider/provider.dart';
import 'package:temple_app/Common/commonTextstyle.dart';
import 'package:temple_app/MODEL/templelistingmodel.dart';
import 'package:temple_app/modules/screens/temple_listing_screen/controller/temple.controller.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:collection/collection.dart';
// import 'package:url_launcher/url_launcher.dart';

class TempleScreen extends StatefulWidget {
  const TempleScreen({super.key});

  @override
  State<TempleScreen> createState() => _TempleScreenState();
}

class _TempleScreenState extends State<TempleScreen> {
  @override
  Widget build(BuildContext context) {
    final temple = context.select((TempleController obj) => obj.selectedTemple);
    //final Uri _url = Uri.parse('https://flutter.dev');
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        leadingWidth: 36,
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context); // This will return to the previous screen
          },
          child: Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Icon(Icons.arrow_back, size: 20),
          ),
        ),
        title: Text(
          'Temple Profile',
          style: GoogleFonts.inter(
            // Updated to Inter
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color.fromARGB(255, 16, 24, 40),
          ),
        ),
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Column(
                  children: [
                    CarouselSlider(
                      options: CarouselOptions(
                        height: 250,
                        autoPlay: true,
                        enlargeCenterPage: true,
                        viewportFraction: 1.0,
                      ),
                      items:
                          temple?.templeImageUrl?.map((url) {
                            return Container(
                              width: MediaQuery.of(context).size.width,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  fit: BoxFit.cover,
                                  image: NetworkImage(url),
                                ),
                              ),
                            );
                          }).toList(),
                    ),
                    SizedBox(height: 15),
                  ],
                ),

                Positioned(
                  bottom: 0,
                  right: 25,
                  child: Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(21),
                          border: Border.all(width: 2, color: Colors.white),
                          color: Color.fromARGB(255, 255, 111, 39),
                        ),
                        height: 40,
                        width: 40,

                        child: Center(
                          child: Image.asset(
                            'assets/images/share-forward-line.png',
                            color: Colors.white,
                            width: 20,
                            height: 20,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(21),
                          border: Border.all(width: 2, color: Colors.white),
                          color: Color.fromARGB(255, 255, 111, 39),
                        ),
                        height: 40,
                        width: 40,

                        child: Center(
                          child: Image.asset(
                            'assets/images/heart-line.png',
                            color: Colors.white,
                            width: 20,
                            height: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 25),
            SizedBox(
              width: 480,
              height: 100,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 12.0),
                    child: Row(
                      children: [
                        Text(
                          temple?.name ?? "",

                          style: GoogleFonts.inter(
                            // Updated to Inter
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: Color.fromARGB(255, 16, 24, 40),
                          ),
                        ),
                        SizedBox(width: 2),
                        Text(
                          "(श्री काशी विश्वनाथ मंदिर)",
                          style: TextStyle(fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: EdgeInsets.only(left: 12.0),
                    child: Row(
                      children: [
                        Text(
                          "Primary Deity: ",
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Color.fromARGB(255, 56, 56, 57),
                          ),
                        ),
                        Text(
                          temple?.primaryDeity ?? "",
                          style: GoogleFonts.inter(
                            // Updated to Inter
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 14.0, right: 14),
                    child: Row(
                      children: [
                        Row(
                          children: [
                            SizedBox(
                              height: 10,
                              width: 10,
                              child: Image.asset(
                                "assets/images/map-pin-range-line.png",
                                filterQuality: FilterQuality.high,

                                color: Color.fromARGB(255, 255, 111, 39),
                                fit: BoxFit.cover,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 4.0),
                              child: Text(
                                temple?.templeLocation ?? "",
                                style: GoogleFonts.inter(
                                  // Updated to Inter
                                  fontSize: 15,
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Spacer(),

                        GestureDetector(
                          // onPressed: _launchUrl(_url),
                          child: Container(
                            height: 28,

                            decoration: BoxDecoration(
                              border: Border.all(
                                width: 1,
                                color: const Color.fromARGB(255, 255, 111, 39),
                              ),
                              borderRadius: BorderRadius.circular(5),
                              color: Colors.white,
                            ),
                            child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 11),
                                  child: SizedBox(
                                    height: 14.67,
                                    width: 14.67,
                                    child: Image.asset(
                                      'assets/images/play-circle-line.png',
                                      color: const Color.fromARGB(
                                        255,
                                        255,
                                        111,
                                        39,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 5),
                                Padding(
                                  padding: const EdgeInsets.only(right: 11.0),
                                  child: Text(
                                    'Live Darshan',
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                      color: const Color.fromARGB(
                                        255,
                                        255,
                                        111,
                                        39,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            VisitorInformation(temple),
            SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.only(left: 8, top: 8),
              child: SizedBox(
                width: 480,
                height: 110,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 12),
                      child: Text(
                        "Dive into Divinity",
                        style: GoogleFonts.inter(
                          // Updated to Inter
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color.fromARGB(255, 16, 24, 40),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(21),
                                color: Color.fromRGBO(255, 111, 39, 0.08),
                              ),
                              height: 45,
                              width: 45,

                              child: Center(
                                child: Image.asset(
                                  'assets/images/music.png',

                                  width: 34,
                                  height: 34,
                                ),
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              "Shiva Bhajans",
                              style: GoogleFonts.inter(fontSize: 8), // Updated
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(21),
                                color: Color.fromRGBO(255, 111, 39, 0.08),
                              ),
                              height: 45,
                              width: 45,

                              child: Center(
                                child: Image.asset(
                                  'assets/images/prayer.png',

                                  width: 34,
                                  height: 34,
                                ),
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              "Powerful Mantras",
                              style: GoogleFonts.inter(fontSize: 8), // Updated
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(21),
                                color: Color.fromRGBO(255, 111, 39, 0.08),
                              ),
                              height: 45,
                              width: 45,

                              child: Center(
                                child: Image.asset(
                                  'assets/images/bright-sun.png',

                                  width: 34,
                                  height: 34,
                                ),
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              "Morning Spirituality",
                              style: GoogleFonts.inter(fontSize: 8), // Updated
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(21),
                                color: Color.fromRGBO(255, 111, 39, 0.08),
                              ),
                              height: 45,
                              width: 45,

                              child: Center(
                                child: Image.asset(
                                  'assets/images/meditation.png',

                                  width: 34,
                                  height: 34,
                                ),
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              "Meditation",
                              style: GoogleFonts.inter(fontSize: 8), // Updated
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 5),
            Container(
              width: MediaQuery.of(context).size.width,
              height: 250,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: NetworkImage(
                    "https://staticmapmaker.com/img/google-placeholder.png",
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Container(
                width: 480,

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    width: 1,
                    color: Color.fromARGB(255, 234, 236, 240),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      decoration: const BoxDecoration(
                        color: Color.fromARGB(255, 249, 250, 251),
                        border: Border(
                          bottom: BorderSide(
                            color: Color.fromARGB(255, 234, 236, 240),
                          ),
                        ),
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(10),
                          topLeft: Radius.circular(10),
                        ),
                      ),
                      width: 480,

                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(
                          "Major Festivals & Events",
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Color.fromARGB(255, 16, 24, 40),
                          ), // Updated
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 8),
                          child: Row(
                            children: [
                              Text('• '),
                              Text(
                                temple?.festivalsAndEvents ?? " Data Not Found",
                                style: GoogleFonts.inter(
                                  fontSize: 11,
                                ), // Updated
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 10),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 5),
            expansionTileSection(context, temple),
            cardBuilder(context, temple),
            temple!.reviews!.isEmpty
                ? SizedBox.shrink()
                : Padding(
                  padding: const EdgeInsets.only(left: 21),
                  child: Text(
                    "Devotee reviews",
                    style: GoogleFonts.inter(
                      // Updated to Inter
                      fontWeight: FontWeight.w600,
                      color: Color.fromARGB(255, 16, 24, 40),
                      fontSize: 16,
                    ),
                  ),
                ),
            SizedBox(height: 6),
            reviewCard(temple),
          ],
        ),
      ),
      // bottomNavigationBar: BottomNavigationBar(
      //   type: BottomNavigationBarType.fixed,
      //   selectedItemColor: Colors.orange,
      //   unselectedItemColor: Colors.grey,
      //   selectedLabelStyle: GoogleFonts.inter(fontSize: 12), // Updated
      //   unselectedLabelStyle: GoogleFonts.inter(fontSize: 12), // Updated
      //   items: const [
      //     BottomNavigationBarItem(icon: Icon(Icons.card_travel), label: "Trip"),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.menu_book),
      //       label: "Library",
      //     ),
      //     BottomNavigationBarItem(icon: Icon(Icons.home, size: 40), label: ""),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.attach_money),
      //       label: "Donation",
      //     ),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.shopping_cart),
      //       label: "Shop",
      //     ),
      //   ],
      // ),
    );
  }
}

// _launchUrl(_url) async {
//   if (!await launchUrl(_url)) {
//     throw Exception('Could not launch $_url');
//   }
// }

Widget expansionTileSection(BuildContext context, TempleModel? temple) {
  return Column(
    children: [
      SizedBox(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Theme(
              data: Theme.of(
                context,
              ).copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                title: Text(
                  "Historical Background",
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    color: Color.fromARGB(255, 56, 56, 57),
                  ), // Updated
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 11,
                      top: 11,
                      bottom: 11,
                    ),
                    child: Text(
                      temple?.historicalBg ?? ' Not Available',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ), // Updated
                    ),
                  ),
                ],
              ),
            ),
            Divider(color: CommonTextStyle.orangecolor),
            Theme(
              data: Theme.of(
                context,
              ).copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                title: Text(
                  "Mythological Story",
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    color: Color.fromARGB(255, 56, 56, 57),
                  ), // Updated
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      temple?.mythologicalStory ?? ' Not Available',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ), // Updated
                    ),
                  ),
                ],
              ),
            ),
            Divider(color: CommonTextStyle.orangecolor),
            Theme(
              data: Theme.of(
                context,
              ).copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                title: Text(
                  "Spiritual Significance",

                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    color: Color.fromARGB(255, 56, 56, 57),
                  ), // Updated
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      temple?.spiritualSignificance ?? ' Not Available',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ), // Updated
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10.0),
          ],
        ),
      ),
    ],
  );
}

Widget cardBuilder(BuildContext context, TempleModel? temple) {
  return SizedBox(
    height: MediaQuery.of(context).size.height * 0.32,
    width: MediaQuery.of(context).size.width,
    child: PageView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: temple?.videoLinks?.length ?? 0,
      itemBuilder: (context, index) {
        String? videoId;
        videoId = YoutubePlayer.convertUrlToId(
          temple?.videoLinks?[index] ?? " ",
        );
        YoutubePlayerController controller = YoutubePlayerController(
          initialVideoId: videoId ?? "",
          flags: YoutubePlayerFlags(autoPlay: false, mute: true),
        );
        return Padding(
          padding: const EdgeInsets.only(left: 11.0),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(11)),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.3,
                  width: MediaQuery.of(context).size.width * 0.92,
                  child: YoutubePlayer(
                    liveUIColor: Colors.red,

                    controller: controller,
                    showVideoProgressIndicator: true,
                    progressIndicatorColor: Colors.white,
                    progressColors: const ProgressBarColors(
                      playedColor: Colors.red,
                      handleColor: Colors.redAccent,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}

Widget reviewCard(TempleModel? temple) {
  return ListView.builder(
    shrinkWrap: true,
    physics: NeverScrollableScrollPhysics(),
    itemCount: temple?.reviews?.length ?? 0,
    itemBuilder: (context, index) {
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 43,
                  height: 43,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,

                    border: Border.all(width: 3, color: Colors.white),
                  ),
                  child: Image.network(
                    temple?.reviews?[index].user?.customer?.profileImageLink ??
                        "",
                  ),
                ),
                SizedBox(width: 15),
                Text(
                  temple?.reviews?[index].user?.customer?.name ??
                      'not Available',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color.fromARGB(255, 16, 24, 40),
                  ), // Updated
                ),
              ],
            ),
            SizedBox(height: 6),

            Padding(
              padding: const EdgeInsets.only(left: 61.0),
              child: Text(
                temple?.reviews?[index].review ?? "not review",
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                  color: Color.fromARGB(255, 102, 112, 33),
                ), // Updated
              ),
            ),
            SizedBox(height: 11),
          ],
        ),
      );
    },
  );
}

Widget VisitorInformation(TempleModel? temple) {
  return Padding(
    padding: const EdgeInsets.all(10.0),
    child: Container(
      width: 480,

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(width: 1, color: Color.fromARGB(255, 218, 224, 230)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 234, 236, 240).withOpacity(0.2),
              border: Border(
                bottom: BorderSide(color: Color.fromARGB(255, 218, 224, 230)),
              ),
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(10),
                topLeft: Radius.circular(10),
              ),
            ),
            width: 480,
            height: 45,
            child: Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                "Visitor Information",
                style: GoogleFonts.inter(
                  // Updated
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                children: [
                  Text(
                    "Darshan:",
                    style: GoogleFonts.inter(
                      // Updated
                      fontSize: 15,
                      color: Colors.black54,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        temple?.timings
                                ?.firstWhereOrNull((element) => element.id == 2)
                                ?.startTime
                                .toString() ??
                            "",
                        style: GoogleFonts.inter(fontSize: 15), // Updated
                      ),
                      Text(' - '),
                      Text(
                        temple?.timings
                                ?.firstWhereOrNull((element) => element.id == 2)
                                ?.endTime
                                .toString() ??
                            "",
                        style: GoogleFonts.inter(fontSize: 15), // Updated
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(width: 20),
              Column(
                children: [
                  Text(
                    "Mangala Aarti:",
                    style: GoogleFonts.inter(
                      // Updated
                      fontSize: 15,
                      color: Colors.black54,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        temple?.timings
                                ?.firstWhereOrNull((element) => element.id == 1)
                                ?.startTime
                                .toString() ??
                            "",
                        style: GoogleFonts.inter(fontSize: 15), // Updated
                      ),
                      Text(' - '),
                      Text(
                        temple?.timings
                                ?.firstWhereOrNull((element) => element.id == 1)
                                ?.endTime
                                .toString() ??
                            "",
                        style: GoogleFonts.inter(fontSize: 15), // Updated
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 10),
          Divider(color: Color.fromARGB(255, 218, 224, 230)),

          Padding(
            padding: const EdgeInsets.only(
              left: 10.0,
              right: 10,
              top: 15,
              bottom: 14,
            ),
            child: Text(
              "• ${temple?.visitorInfo}",
              style: GoogleFonts.inter(), // Updated
            ),
          ),
          SizedBox(height: 10),
          Container(
            width: 400,
            height: 36,
            decoration: const BoxDecoration(
              color: Color.fromRGBO(255, 165, 53, 0.05),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(6),
                bottomRight: Radius.circular(6),
              ),
            ),
            child: Center(
              child: Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: Color.fromARGB(255, 255, 111, 39),
                    ),
                  ),
                ),
                child: Text(
                  "Reserve Pooja Tickets",
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: Color.fromARGB(255, 255, 111, 39),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
