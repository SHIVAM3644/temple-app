import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ignore: depend_on_referenced_packages
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// ignore: depend_on_referenced_packages
import 'package:dotted_border/dotted_border.dart';
import 'package:temple_app/Common/commonTextstyle.dart';
// import 'package:provider/provider.dart';
// import 'package:temple_app/modules/Homepage/View/homepageScreen.dart';
// import 'package:temple_app/modules/personal_info/Controller/personal.infocontroller.dart';

class Adminedittemple extends StatefulWidget {
  const Adminedittemple({super.key});

  @override
  State<Adminedittemple> createState() => _AdminInfoState();
}

class _AdminInfoState extends State<Adminedittemple> {
  var templeName_data = TextEditingController();
  var primaryDeityname_data = TextEditingController();
  var liveDarshan_data = TextEditingController();
  var visitorInfo_data = TextEditingController();
  var festivalEvent_data = TextEditingController();
  var historicalBackground_data = TextEditingController();
  var mythologicalStory_data = TextEditingController();
  var spiritualSignificance_data = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        toolbarHeight: 0,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Column(
            children: [
              SizedBox(height: 21),
              titlebar(context),
              Padding(
                padding: const EdgeInsets.only(top: 25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Enterdata(
                      context,
                      templeName_data,
                      'Temple name',
                      'Enter  temple name',
                      false,
                    ),
                    Enterdata(
                      context,
                      primaryDeityname_data,
                      'Primary deity',
                      'Enter  temple name',
                      false,
                    ),
                    dropdownmenu(context, 'Temple location', 'Choose loaction'),
                    Enterdata(
                      context,
                      liveDarshan_data,
                      'Live darshan link',
                      'www.live.com',
                      false,
                    ),
                    Enterdata(
                      context,
                      visitorInfo_data,
                      'Visitor info',
                      'Type here...',
                      true,
                    ),
                    imageSelector(),
                    Enterdata(
                      context,
                      festivalEvent_data,
                      'Festival & Events',
                      'Type here...',
                      true,
                    ),
                    Enterdata(
                      context,
                      historicalBackground_data,
                      'Historical background',
                      'Type here...',
                      true,
                    ),
                    Enterdata(
                      context,
                      mythologicalStory_data,
                      'Mythological story',
                      'Type here...',
                      true,
                    ),
                    Enterdata(
                      context,
                      spiritualSignificance_data,
                      'Spiritual significance',
                      'Type here...',
                      true,
                    ),
                    SizedBox(height: 5),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 21),
                      child: SizedBox(
                        width: 350,
                        height: MediaQuery.of(context).size.height * 0.043,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            // fixedSize: Size.fromWidth(350),
                            backgroundColor: Color.fromARGB(255, 255, 111, 39),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                6,
                              ), // Rounded corners
                            ),
                          ),
                          onPressed: () {},
                          child: Text(
                            'Publish Temple',
                            style: CommonTextStyle.s14w600.copyWith(
                              color: Colors.white,
                            ),
                          ),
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
    );
  }
}

Widget titlebar(BuildContext context) {
  var hsize = MediaQuery.of(context).size.height;
  return SizedBox(
    width: MediaQuery.of(context).size.width * 0.9,
    child: Row(
      children: [
        FaIcon(FontAwesomeIcons.arrowLeft, size: 18),
        SizedBox(width: 9),
        Text(
          'Edit Temple',
          style: CommonTextStyle.s14w600.copyWith(
            color: CommonTextStyle.darkbluecolor,
          ),
        ),
        Spacer(),
        Container(
          height: hsize * 0.033,
          width: 77,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            color: const Color.fromARGB(255, 255, 111, 39),
          ),
          child: Padding(
            padding: const EdgeInsets.only(
              top: 5,
              bottom: 5,
              left: 25,
              right: 10,
            ),
            child: Text(
              'Save ',
              style: CommonTextStyle.s14w600.copyWith(color: Colors.white),
            ),
          ),
        ),
      ],
    ),
  );
}

Widget imageSelector() {
  return Padding(
    padding: const EdgeInsets.only(bottom: 21),
    child: DottedBorder(
      dashPattern: [6, 3],
      color: Color.fromARGB(255, 208, 213, 221),
      borderType: BorderType.RRect,
      radius: Radius.circular(8),
      child: SizedBox(
        height: 131,
        width: 350,

        child: Padding(
          padding: const EdgeInsets.only(
            left: 25,
            right: 25,
            top: 15,
            bottom: 15,
          ),
          child: Column(
            children: [
              SizedBox(height: 2),
              SizedBox(
                height: 40,
                width: 40,
                child: Image.asset('assets/images/Featured icon.png'),
              ),
              SizedBox(height: 11),
              Text(
                'Click to upload Profile Picture',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color.fromARGB(255, 255, 111, 39),
                ),
              ),
              SizedBox(height: 5),
              Text(
                'SVG, PNG, JPG or GIF (max. 800x400px)',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Color.fromARGB(255, 102, 112, 133),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

Widget dropdownmenu(BuildContext context, String labelText, String hintText) {
  var hsize = MediaQuery.of(context).size.height;
  return Padding(
    padding: const EdgeInsets.only(bottom: 21),
    child: SizedBox(
      height: hsize * 0.078,
      width: 350,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            labelText,
            style: CommonTextStyle.s14w500.copyWith(
              color: CommonTextStyle.filtercolor,
            ),
          ),
          Spacer(),
          GestureDetector(
            child: Container(
              height: hsize * 0.05,
              width: 350,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(8)),
                border: Border.all(
                  width: 1,
                  color: Color.fromARGB(255, 208, 213, 221),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Text(
                      hintText,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: Color.fromARGB(255, 191, 191, 191),
                      ),
                    ),
                    Spacer(),
                    Image.asset(
                      'assets/images/arrow1.png',

                      height: 11,
                      width: 11,
                    ),
                    SizedBox(width: 11),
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

Widget Enterdata(
  BuildContext context,
  TextEditingController inputdata,
  String labelText,
  String hintText,
  bool multiline,
) {
  var hsize = MediaQuery.of(context).size.height;
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,

    children: [
      Text(
        labelText,
        style: CommonTextStyle.s14w500.copyWith(
          color: CommonTextStyle.filtercolor,
        ),
      ),
      SizedBox(height: 9),
      SizedBox(
        width: 350,

        child: TextField(
          controller: inputdata,
          cursorHeight: 15,
          cursorColor: Colors.black,
          cursorWidth: 1,
          minLines:
              multiline
                  ? labelText == 'Visitor info'
                      ? 4
                      : 3
                  : 1,
          maxLines: multiline ? 4 : 1,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: CommonTextStyle.s15w400.copyWith(
              color: CommonTextStyle.texthintcolor,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: Color.fromARGB(255, 208, 213, 221),
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: Color.fromARGB(255, 208, 213, 221),
                width: 1,
              ),
            ),
          ),
        ),
      ),
      SizedBox(height: 20),
    ],
  );
}
