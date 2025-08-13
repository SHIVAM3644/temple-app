import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:temple_app/Livedarshan_screen/live_darshan_screen.dart';
import 'package:temple_app/Screens/Music.dart';
import 'package:temple_app/modules/AdminEditTemple/View/adminedittemple.dart';
import 'package:temple_app/modules/Admintravelagent.dart/View/admintravelagentdetail.dart';
import 'package:temple_app/modules/Agentdetails/View/agentdetailscreen.dart';
import 'package:temple_app/modules/Festival%20Insight/View/festivalinsightscreen.dart';
import 'package:temple_app/modules/Homepage/View/homepageScreen.dart';
import 'package:temple_app/modules/Scriptures/View/scriptures.dart';
import 'package:temple_app/modules/SearchScreen/View/search_screen.dart';
import 'package:temple_app/modules/personal_info/Controller/personal.infocontroller.dart';
import 'package:temple_app/modules/personal_info/View/personal_info.dart';
import 'package:temple_app/modules/screens/temple_listing_screen/controller/temple.controller.dart';
import 'package:temple_app/modules/screens/temple_library_screen/view/temple_library_screen.dart';
import 'package:temple_app/modules/screens/temple_listing_screen/view/temple_listing.dart';
import 'package:temple_app/modules/screens/temple_profile_screen/view/temple_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => TempleController())],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.black38),
        ),
        home: TempleLibraryScreen(),
      ),
    );
  }
}
