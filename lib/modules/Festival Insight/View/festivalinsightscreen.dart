import 'package:flutter/material.dart';

import 'package:temple_app/Common/commonTextstyle.dart';

class Festivalinsightscreen extends StatefulWidget {
  const Festivalinsightscreen({super.key});

  @override
  State<Festivalinsightscreen> createState() => _FestivalinsightscreenState();
}

class _FestivalinsightscreenState extends State<Festivalinsightscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Icon(Icons.arrow_back, size: 20),
        ),
        centerTitle: false,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        leadingWidth: 31,

        title: Text(
          'Festival Insights',
          style: CommonTextStyle.s16w600.copyWith(
            color: CommonTextStyle.darkbluecolor,
          ),
        ),
      ),

      body: eventdate(),
    );
  }
}

Widget eventdate() {
  return Column(
    children: [
      SizedBox(height: 10),
      Expanded(
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: 11,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, bottom: 15),
              child: Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: Color.fromARGB(255, 234, 235, 240),
                    ),
                  ),
                ),
                height: 90,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 74,
                      width: 70,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: CommonTextStyle.orangecolor,
                          width: 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          Container(
                            height: 25,
                            width: 70,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(9),
                                topRight: Radius.circular(9),
                              ),
                              color: CommonTextStyle.orangecolor,
                            ),
                            child: Center(
                              child: Text(
                                'Mar',
                                style: CommonTextStyle.s16w600.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 47,
                            child: Center(
                              child: Text(
                                '25',
                                style: CommonTextStyle.s24w600.copyWith(
                                  color: CommonTextStyle.datecolor,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 5),
                          Text(
                            'Rama Navami',
                            style: CommonTextStyle.s16w600.copyWith(
                              color: CommonTextStyle.datecolor,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'Grand celebrations in Ayodhya, Rameshwaram',
                            style: CommonTextStyle.s12w500.copyWith(
                              color: CommonTextStyle.lightgreycolor,
                            ),
                          ),
                          Text(
                            'Birth of Lord Rama',
                            style: CommonTextStyle.s12w500.copyWith(
                              color: CommonTextStyle.datecolor,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    ],
  );
}
