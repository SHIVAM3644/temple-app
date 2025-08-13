// ignore_for_file: depend_on_referenced_packages

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class TempleSearchScreen extends StatelessWidget {
  const TempleSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        toolbarHeight: 11,
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 21, left: 20, right: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              searchTemples(context),
              SizedBox(height: MediaQuery.of(context).size.height * 0.016),
              Text(
                "Search results",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Color.fromARGB(255, 102, 112, 133),
                ),
              ),
              templeList(context),
            ],
          ),
        ),
      ),
    );
  }
}

Widget searchTemples(BuildContext context) {
  return Container(
    height: MediaQuery.of(context).size.height * 0.05,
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
          padding: const EdgeInsets.only(left: 15.0),
          child: SizedBox(
            height: 15,
            width: 15,
            child: Image.asset('assets/images/leftarrow.png'),
          ),
        ),
        SizedBox(width: 1),
        SizedBox(
          height: 22,
          width: 259,
          child: TextFormField(
            cursorHeight: 15,
            cursorColor: Colors.black,
            decoration: InputDecoration(
              hintText: 'Search for temples, deities, locations',
              hintStyle: TextStyle(
                color: const Color.fromARGB(255, 187, 190, 193),
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),

              border: InputBorder.none,
            ),
          ),
        ),
        Spacer(),
        Padding(
          padding: const EdgeInsets.only(right: 11),
          child: FaIcon(
            FontAwesomeIcons.search,
            size: 20,
            color: const Color.fromARGB(255, 187, 190, 193),
          ),
        ),
      ],
    ),
  );
}

Widget templeList(BuildContext context) {
  return SizedBox(
    height: MediaQuery.of(context).size.height * 0.83,

    child: ListView.builder(
      itemCount: 5,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(top: 10),
          child: SizedBox(
            width: 350,
            height: MediaQuery.of(context).size.height * 0.06,
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(4)),
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height * 0.06,
                    width: 69.95,
                    child: Image.asset(
                      'assets/images/temple.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(width: 12.32),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.008,
                    ),
                    Text(
                      "Kashi Vishwanath temple",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color.fromARGB(255, 35, 51, 74),
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.0045,
                    ),
                    Row(
                      children: [
                        SizedBox(
                          height: 10,
                          width: 10,
                          child: Image.asset(
                            'assets/images/Group 1707479367.png',
                          ),
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Varanasi, UP ',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                            color: const Color.fromARGB(255, 102, 112, 133),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Spacer(),
                Column(
                  children: [
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.013,
                    ),
                    SizedBox(
                      width: 20,
                      height: 20,
                      child: Image.asset('assets/images/rightarrow.png'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}
