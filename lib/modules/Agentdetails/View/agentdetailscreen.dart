import 'package:flutter/material.dart';

import 'package:temple_app/Common/commonTextstyle.dart';

class Agentdetailscreen extends StatefulWidget {
  const Agentdetailscreen({super.key});

  @override
  State<Agentdetailscreen> createState() => _AgentdetailscreenState();
}

class _AgentdetailscreenState extends State<Agentdetailscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: false,
        leadingWidth: 36,

        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        leading: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back, size: 20),
          ),
        ),
        title: Text(
          'Sharma Pilgrimage Tours',
          style: CommonTextStyle.s16w600.copyWith(
            color: CommonTextStyle.darkbluecolor,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 23.0),
            child: Container(
              height: 32,

              decoration: BoxDecoration(
                border: Border.all(color: Color.fromARGB(255, 234, 236, 240)),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(width: 10),
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Image.asset(
                      'assets/images/share-forward-line.png',
                      color: CommonTextStyle.filtercolor,
                      width: 16,
                      height: 16,
                    ),
                  ),
                  SizedBox(width: 8),
                  Padding(
                    padding: const EdgeInsets.only(right: 10.0),
                    child: Text(
                      "Share",
                      style: CommonTextStyle.s14w600.copyWith(
                        color: CommonTextStyle.filtercolor,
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
            SizedBox(height: 18),
            travelagentcontainer(context),
            dicoverTemples(context),
          ],
        ),
      ),
    );
  }
}

Widget travelagentcontainer(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.only(left: 20, right: 20),
    child: Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: CommonTextStyle.orangecolor, width: 1),
      ),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(6),
                topRight: Radius.circular(6),
              ),
              border: Border(
                bottom: BorderSide(color: CommonTextStyle.orangecolor),
              ),
              color: Color.fromRGBO(255, 165, 53, 0.05),
            ),
            child: Row(
              children: [
                SizedBox(width: 12),
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.amber,
                  ),
                  // child: Image.asset(
                  //   'assets/images/profile.png',
                  //   fit: BoxFit.contain,
                  // ),
                ),
                SizedBox(width: 6),
                Column(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 10),
                        Text(
                          'Travel Agent',
                          style: CommonTextStyle.s8w400.copyWith(
                            color: CommonTextStyle.agentdetailcolor,
                          ),
                        ),

                        Text(
                          'Sharma Pilgrimage Tours',
                          overflow: TextOverflow.ellipsis,
                          style: CommonTextStyle.s12w500.copyWith(
                            color: CommonTextStyle.darkbluecolor,
                          ),
                        ),
                        SizedBox(height: 10),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(
              left: 12,
              right: 12,
              top: 13,
              bottom: 10,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  height: 15,
                  width: 15,
                  child: Image.asset(
                    'assets/images/briefcase-4-line.png',
                    color: CommonTextStyle.orangecolor,
                  ),
                ),
                SizedBox(width: 1),
                Text(
                  '10+ Years experience',
                  style: CommonTextStyle.s12w500.copyWith(
                    color: CommonTextStyle.agentdetailcolor,
                  ),
                ),
                Spacer(),
                SizedBox(
                  height: 15,
                  width: 15,
                  child: Image.asset(
                    'assets/images/star-line.png',
                    color: CommonTextStyle.orangecolor,
                  ),
                ),
                SizedBox(width: 1),
                Text(
                  '4.8 | 12K Reviews',
                  style: CommonTextStyle.s12w500.copyWith(
                    color: CommonTextStyle.agentdetailcolor,
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(left: 12, right: 12, bottom: 15),
            child: Text(
              'Providing spiritual journeys with comfort and authenticity. Trusted by thousands for hassle-free yatra experiences.',

              style: CommonTextStyle.s11w500.copyWith(
                color: CommonTextStyle.agentdetailcolor,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(left: 12, right: 12, bottom: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 35,
                  width: MediaQuery.of(context).size.width * 0.405,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Color.fromARGB(
                          255,
                          255,
                          165,
                          53,
                        ).withOpacity(0.5),
                        blurRadius: 0.7,
                        spreadRadius: 0.2,
                        offset: Offset(1.5, 0.9),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: MediaQuery.of(context).size.width * 0.08),
                      Image.asset(
                        'assets/images/whatsapp-line.png',
                        color: CommonTextStyle.orangecolor,
                        width: 17,
                        height: 17,
                      ),
                      SizedBox(width: 6),
                      Padding(
                        padding: const EdgeInsets.only(right: 10.0),
                        child: Text(
                          "Chat now",
                          style: CommonTextStyle.s14w600.copyWith(
                            color: CommonTextStyle.orangecolor,
                          ), // Updated to Inter
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  height: 36,
                  width: MediaQuery.of(context).size.width * 0.405,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    color: CommonTextStyle.orangecolor,
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: MediaQuery.of(context).size.width * 0.04),
                      Image.asset(
                        'assets/images/phone-line.png',
                        color: Colors.white,
                        width: 17,
                        height: 17,
                      ),
                      SizedBox(width: 6),
                      Padding(
                        padding: const EdgeInsets.only(right: 10.0),
                        child: Text(
                          "Schedule a call",
                          style: CommonTextStyle.s14w600.copyWith(
                            color: Colors.white,
                          ), // Updated to Inter
                        ),
                      ),
                    ],
                  ),
                ),
              ],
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
                'Featured package',
                style: CommonTextStyle.s16w600.copyWith(
                  color: CommonTextStyle.darkbluecolor,
                ),
              ),
              Text(
                'View more',
                style: CommonTextStyle.s14w500.copyWith(
                  color: CommonTextStyle.orangecolor,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 21),
        // this is space of scroll area
        ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: 3,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(right: 20, bottom: 16),
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.3),
                          spreadRadius: 1,
                          blurRadius: 3,
                        ),
                      ],
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        //this container is used for box shadow on image
                        ClipRRect(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(6),
                            topRight: Radius.circular(6),
                          ),
                          child: SizedBox(
                            height: 132,
                            width: MediaQuery.of(context).size.width,
                            child: Image.asset(
                              'assets/images/banaras_ghat.png',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        //Detail of trip
                        SizedBox(height: 10),

                        Row(
                          children: [
                            SizedBox(width: 12),
                            Text(
                              overflow: TextOverflow.ellipsis,
                              "Kashi & Ayodhya Yatra",
                              style: CommonTextStyle.s14w600.copyWith(
                                color: CommonTextStyle.darkbluecolor,
                              ),
                            ),
                            Spacer(),
                            Text(
                              "₹15,000",
                              style: CommonTextStyle.s14w600.copyWith(
                                color: CommonTextStyle.orangecolor,
                              ),
                            ),
                            SizedBox(width: 14),
                          ],
                        ),
                        SizedBox(height: 4),
                        Padding(
                          padding: const EdgeInsets.only(left: 12),
                          child: Text(
                            overflow: TextOverflow.ellipsis,
                            'Includes: Transport, Stay, VIP Darshan, Guide',
                            style: CommonTextStyle.s12w500.copyWith(
                              color: CommonTextStyle.agentdetailcolor,
                            ),
                          ),
                        ),
                        SizedBox(height: 16),
                        Container(
                          height: 32,
                          decoration: BoxDecoration(
                            color: Color.fromRGBO(255, 165, 53, 0.05),
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(6),
                              bottomRight: Radius.circular(6),
                            ),
                          ),
                          child: Row(
                            children: [
                              SizedBox(width: 12),
                              SizedBox(
                                height: 15,
                                width: 15,
                                child: Image.asset(
                                  'assets/images/star-fill.png',
                                  color: CommonTextStyle.orangecolor,
                                ),
                              ),
                              SizedBox(width: 5),
                              Text(
                                '4.8 | 120 reviews',
                                style: CommonTextStyle.s12w500.copyWith(
                                  color: CommonTextStyle.agentdetailcolor,
                                ),
                              ),
                              Spacer(),
                              Text(
                                'View details',
                                style: CommonTextStyle.s12w600.copyWith(
                                  color: CommonTextStyle.orangecolor,
                                ),
                              ),
                              SizedBox(
                                height: 15,
                                width: 15,
                                child: Image.asset(
                                  'assets/images/rightarrow.png',
                                  color: CommonTextStyle.orangecolor,
                                ),
                              ),
                              SizedBox(width: 12),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    left: MediaQuery.of(context).size.width * 0.68,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(6),
                          bottomLeft: Radius.circular(6),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: 8,
                          right: 8,
                          top: 6,
                          bottom: 6,
                        ),
                        child: Text(
                          overflow: TextOverflow.ellipsis,
                          '5 days Yatra',
                          style: CommonTextStyle.s12w600.copyWith(
                            color: CommonTextStyle.orangecolor,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    ),
  );
}
