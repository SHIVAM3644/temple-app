import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ignore: depend_on_referenced_packages
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// ignore: depend_on_referenced_packages
import 'package:dotted_border/dotted_border.dart';
// import 'package:provider/provider.dart';
// import 'package:temple_app/modules/Homepage/View/homepageScreen.dart';
// import 'package:temple_app/modules/personal_info/Controller/personal.infocontroller.dart';

class PersonalInfo extends StatefulWidget {
  const PersonalInfo({super.key});

  @override
  State<PersonalInfo> createState() => _PersonalInfoState();
}

class _PersonalInfoState extends State<PersonalInfo> {
  @override
  @override
  @override
  Widget build(BuildContext context) {
    TextEditingController name_data = TextEditingController();
    TextEditingController mobile_no_data = TextEditingController();
    TextEditingController email_data = TextEditingController();
    TextEditingController Upcoming_Temples_visit_data = TextEditingController();
    TextEditingController Wishlist_temples_data = TextEditingController();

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
                  children: [
                    enterData(context, name_data, 'Full Name', 'Enter name'),
                    imageSelector(),

                    enterData(
                      context,
                      mobile_no_data,
                      'Mobile Number',
                      'Enter mobile number',
                    ),
                    enterData(
                      context,
                      email_data,
                      'Email Address',
                      'Enter email',
                    ),

                    dropdownmenu(context, 'Location', 'Choose location'),
                    dropdownmenu(context, 'Favorite Deities', 'Choose deities'),
                    dropdownmenu(
                      context,
                      'Favorite Festivals',
                      'Choose festival',
                    ),
                    dropdownmenu(context, 'Temples Visited', 'Choose temples'),
                    enterData(
                      context,
                      Upcoming_Temples_visit_data,
                      'Upcoming Temple Visits',
                      'Enter temple',
                    ),
                    enterData(
                      context,
                      Wishlist_temples_data,
                      'Wishlist Temples',
                      'Enter temple',
                    ),
                    SizedBox(height: 5),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 21),
                      child: SizedBox(
                        width: 350,
                        height: MediaQuery.of(context).size.height * 0.038,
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
                            'Save info',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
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
          'Personal Information',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: const Color.fromARGB(255, 16, 24, 40),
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
              left: 10,
              right: 10,
            ),
            child: Text(
              'Save ',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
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
        height: 126,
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

Widget enterData(
  BuildContext context,
  TextEditingController inputdata,
  String labelText,
  String hintText,
) {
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
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: const Color.fromARGB(255, 16, 24, 40),
            ),
          ),
          Spacer(),
          Container(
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
              child: TextField(
                controller: inputdata,
                inputFormatters: [
                  labelText == 'Mobile Number'
                      ? FilteringTextInputFormatter.digitsOnly
                      : FilteringTextInputFormatter.singleLineFormatter,
                ],
                keyboardType:
                    labelText == 'Full Name'
                        ? TextInputType.name
                        : labelText == 'Mobile Number'
                        ? TextInputType.number
                        : TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: hintText,
                  hintStyle: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Color.fromARGB(255, 191, 191, 191),
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
        ],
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
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: const Color.fromARGB(255, 16, 24, 40),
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
