import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:temple_app/modules/screens/temple_listing_screen/view/temple_listing.dart';

class homepagescreen extends StatefulWidget {
  const homepagescreen({super.key});

  @override
  State<homepagescreen> createState() => _HomepagescreenState();
}

class _HomepagescreenState extends State<homepagescreen> {
  @override
  Widget build(BuildContext context) {
    String quotes = "'s";
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height * 0.25,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/prem_mandir.png'),
                fit: BoxFit.cover,
              ),
            ),
            child: Stack(
              children: [
                Container(
                  // Overlay to darken the image
                  width: double.infinity,
                  height: double.infinity,
                  color: Colors.black.withOpacity(
                    0.5,
                  ), // Adjust opacity for darkness
                ),

                Positioned(
                  left: 55,
                  child: Column(
                    children: [
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.14,
                      ),
                      Text(
                        'Welcome back!',

                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontStyle: FontStyle.italic,
                          fontSize: 20,
                        ),
                      ),
                      Text(
                        'Discover the Spiritual Essence of india$quotes Temples',

                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                          fontStyle: FontStyle.italic,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: MediaQuery.of(context).size.height * 0.21),

                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(25),
                        topRight: Radius.circular(25),
                      ),
                    ),
                    height: MediaQuery.of(context).size.height * 0.8,
                    width: MediaQuery.of(context).size.width,
                    child: Column(
                      children: [
                        searchTemples(),
                        dicoverTemples(context),
                        divineLiveDarshan(context),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: MediaQuery.of(context).size.width * 0.85,
            top: MediaQuery.of(context).size.height * 0.05,
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TempleListingScreen(),
                  ),
                );
              },
              child: Container(
                height: 40,
                width: 40,
                child: Image.asset('assets/images/profile.png'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Widget searchTemples() {
  return Padding(
    padding: const EdgeInsets.only(top: 21),
    child: Container(
      height: 42,
      width: 350,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(21),
        border: Border.all(
          color: const Color.fromARGB(255, 187, 190, 193),
          width: 0.5,
        ),
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: FaIcon(
              FontAwesomeIcons.search,
              size: 20,
              color: const Color.fromARGB(255, 187, 190, 193),
            ),
          ),
          SizedBox(width: 8),
          SizedBox(
            height: 42,
            width: 300,
            child: TextFormField(
              cursorHeight: 15,
              cursorColor: Colors.black,
              decoration: InputDecoration(
                label: Text(
                  'Search for temples, deities, locations',
                  style: TextStyle(
                    color: const Color.fromARGB(255, 187, 190, 193),
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                  ),
                ),
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

Widget dicoverTemples(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.only(top: 17, left: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.9,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Discover Temples',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: const Color.fromARGB(255, 16, 24, 40),
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TempleListingScreen(),
                    ),
                  );
                },
                child: Text(
                  'View more',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: const Color.fromARGB(255, 255, 111, 39),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 21),
        ClipRRect(
          borderRadius: BorderRadius.all(Radius.circular(11)),
          child: SizedBox(
            height: 195,
            width: MediaQuery.of(context).size.width,

            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 3,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 11),
                  child: Stack(
                    children: [
                      Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(11),
                              topRight: Radius.circular(11),
                            ),
                            child: SizedBox(
                              height: 132,
                              width: 220,
                              child: Image.asset(
                                'assets/images/kashi_Vishwanath.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(11),
                                bottomRight: Radius.circular(11),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.3),
                                  spreadRadius: 1,
                                  blurRadius: 3,
                                ),
                              ],
                            ),
                            height: 50,
                            width: 220,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 11),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 5),
                                  Text(
                                    "Kashi Vishwanath Temple",
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: const Color.fromARGB(
                                        255,
                                        16,
                                        24,
                                        40,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                  Row(
                                    children: [
                                      FaIcon(
                                        FontAwesomeIcons.clock,
                                        color: const Color.fromARGB(
                                          255,
                                          255,
                                          111,
                                          39,
                                        ),
                                        size: 12,
                                      ),
                                      SizedBox(width: 3),
                                      Text(
                                        '6:00 AM - 9:00 PM',
                                        style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w400,
                                          color: const Color.fromARGB(
                                            255,
                                            102,
                                            112,
                                            133,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      Positioned(
                        top: 117,
                        child: Container(
                          height: 16,

                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(5),
                            ),
                          ),
                          child: Row(
                            children: [
                              SizedBox(width: 5),
                              SizedBox(
                                height: 10,
                                width: 10,
                                child: Image.asset(
                                  'assets/images/map-pin-range-line.png',
                                  color: const Color.fromARGB(
                                    255,
                                    255,
                                    111,
                                    39,
                                  ),
                                ),
                              ),
                              SizedBox(width: 3),
                              Text(
                                overflow: TextOverflow.ellipsis,
                                'Varanasi, UP',
                                style: TextStyle(
                                  fontSize: 8,
                                  fontWeight: FontWeight.w400,
                                  color: const Color.fromARGB(
                                    255,
                                    102,
                                    112,
                                    133,
                                  ),
                                ),
                              ),
                              SizedBox(width: 5),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    ),
  );
}

Widget divineLiveDarshan(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.only(top: 17, left: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          'Experience Divine Live Darshan',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: const Color.fromARGB(255, 16, 24, 40),
          ),
        ),
        SizedBox(height: 21),
        ClipRRect(
          borderRadius: BorderRadius.all(Radius.circular(11)),
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.34,
            width: MediaQuery.of(context).size.width,

            child: ListView.builder(
              padding: EdgeInsets.all(0),
              shrinkWrap: true,
              itemCount: 7,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 21, bottom: 21),
                  child: ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(11)),
                    child: Container(
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/ram_mandir.png'),
                          fit: BoxFit.fill,
                          filterQuality: FilterQuality.high,
                        ),
                      ),
                      height: MediaQuery.of(context).size.height * 0.165,
                      width: MediaQuery.of(context).size.width,
                      child: Column(
                        children: [
                          Spacer(),
                          SizedBox(height: 11),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 7, left: 11),

                            child: Container(
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.44),
                                    spreadRadius: 9,
                                    blurRadius: 5,
                                    offset: Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    'Ram Mandir,Ayodhya',

                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                  SizedBox(
                                    height: 18,
                                    width: 18,
                                    child: Image.asset(
                                      'assets/images/rfid-fill.png',
                                    ),
                                  ),
                                  Spacer(),
                                  Container(
                                    height: 28,
                                    width: 95,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      color: Colors.white,
                                    ),
                                    child: Row(
                                      children: [
                                        SizedBox(width: 11),
                                        SizedBox(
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
                                        SizedBox(width: 5),
                                        Flexible(
                                          child: Text(
                                            'Watch Now ',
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
                                  SizedBox(width: 11),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    ),
  );
}
