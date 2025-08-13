import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:temple_app/Common/commonTextstyle.dart';

class Admintravelagentdetail extends StatefulWidget {
  const Admintravelagentdetail({super.key});

  @override
  State<Admintravelagentdetail> createState() => _AdmintravelagentdetailState();
}

class _AdmintravelagentdetailState extends State<Admintravelagentdetail> {
  var searchData = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: false,
        leadingWidth: 36,

        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,

        title: Text(
          'Travel agents',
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
                border: Border.all(color: CommonTextStyle.orangecolor),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(width: 8),
                  FaIcon(
                    FontAwesomeIcons.plus,
                    color: CommonTextStyle.orangecolor,
                    size: 10,
                  ),
                  SizedBox(width: 5),
                  Padding(
                    padding: const EdgeInsets.only(right: 10.0),
                    child: Text(
                      "Add agent",
                      style: CommonTextStyle.s14w600.copyWith(
                        color: CommonTextStyle.orangecolor,
                      ), // Updated to Inter
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 21),

            searchbar(
              context,
              'Search for scriptures, bhajans, videos…',
              searchData,
            ),
            SizedBox(height: 18),
            agentContainer(context),
          ],
        ),
      ),
    );
  }
}

Widget searchbar(
  BuildContext context,
  String hintText,
  TextEditingController inputdata,
) {
  return Row(
    children: [
      SizedBox(
        width: 300,
        child: TextField(
          controller: inputdata,
          cursorHeight: 15,
          cursorColor: Colors.black,
          cursorWidth: 1,

          decoration: InputDecoration(
            prefixIcon: Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Icon(
                Icons.search,
                size: 27,
                color: Color.fromARGB(255, 208, 213, 221),
              ),
            ),

            contentPadding: EdgeInsets.symmetric(
              vertical: 17, // adjust as needed
              horizontal: 12, // tighter horizontal padding reduces space
            ),
            hintText: hintText,
            hintStyle: CommonTextStyle.s12w500.copyWith(
              color: CommonTextStyle.texthintcolor,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(31),
              borderSide: BorderSide(
                color: Color.fromARGB(255, 208, 213, 221),
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide(
                color: Color.fromARGB(255, 208, 213, 221),
                width: 1,
              ),
            ),
          ),
        ),
      ),
      Spacer(),
      Container(
        height: 53,
        width: 53,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(31),
          border: Border.all(color: CommonTextStyle.orangecolor),
        ),
        child: Image.asset(
          'assets/images/equalizer-fill.png',
          color: CommonTextStyle.orangecolor,
          filterQuality: FilterQuality.high,
        ),
      ),
    ],
  );
}

Widget agentContainer(BuildContext context) {
  return Expanded(
    child: GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 14,
        childAspectRatio: 1.24,
      ),
      shrinkWrap: true,

      itemCount: 17,
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(6)),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                spreadRadius: 0.2,
                blurRadius: 1,
                offset: Offset(1, 1),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 11),
              Padding(
                padding: const EdgeInsets.only(left: 10.0),
                child: Row(
                  children: [
                    Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(21),
                        color: Colors.amber,
                      ),
                      // child: Image.asset('assets/images/bright-sun.png'),
                    ),
                    SizedBox(width: 5),
                    Text(
                      'Rahul sharma',
                      overflow: TextOverflow.ellipsis,
                      style: CommonTextStyle.s11w500.copyWith(
                        color: CommonTextStyle.darkbluecolor,
                      ), // Updated
                    ),
                    SizedBox(width: 3),
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(shape: BoxShape.circle),
                      child: Image.asset(
                        'assets/images/verified-badge-fill.png',
                        color: CommonTextStyle.orangecolor,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 11),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: rowdata(false, 'Joined', 'Jan 2024', context),
              ),
              SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: rowdata(
                  true,
                  'assets/images/map-pin-range-line.png',
                  'Mumbai, India',
                  context,
                ),
              ),
              SizedBox(height: 5),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: rowdata(
                  true,
                  'assets/images/phone-line.png',
                  '(765) 322-1399',
                  context,
                ),
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Container(
                    height: 28,
                    width: MediaQuery.of(context).size.width * 0.212,
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 255, 243, 243),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(6),
                      ),
                    ),
                    child: Icon(
                      Icons.close,
                      color: Color.fromARGB(255, 255, 3, 3),
                      size: 17,
                    ),
                  ),
                  SizedBox(width: MediaQuery.of(context).size.width * 0.01),
                  Container(
                    height: 28,
                    width: MediaQuery.of(context).size.width * 0.212,
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 233, 255, 241),
                      borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(6),
                      ),
                    ),
                    child: Icon(
                      Icons.check,
                      color: Color.fromARGB(255, 2, 169, 41),
                      size: 17,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    ),
  );
}

Widget rowdata(bool icon, String title, String data, BuildContext context) {
  return Row(
    children: [
      icon
          ? Image.asset(
            title,
            color: CommonTextStyle.orangecolor,
            height: 15,
            width: 15,
          )
          : SizedBox.shrink(),
      SizedBox(width: 5),
      icon
          ? SizedBox.shrink()
          : Text(
            title,
            style: CommonTextStyle.s12w500.copyWith(
              color: CommonTextStyle.orangecolor,
            ), // Updated
          ),
      SizedBox(width: 5),
      icon
          ? SizedBox(
            width: MediaQuery.of(context).size.width * 0.3,
            child: Text(
              data,

              overflow: TextOverflow.ellipsis,
              style: CommonTextStyle.s12w500.copyWith(
                color: CommonTextStyle.agentdetailcolor,
              ), // Updated
            ),
          )
          : Text(
            data,
            style: CommonTextStyle.s12w500.copyWith(
              color: CommonTextStyle.orangecolor,
            ),
          ),
    ],
  );
}
