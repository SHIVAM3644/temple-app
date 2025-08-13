import 'package:flutter/material.dart';

// ignore: camel_case_types
class personalinfoController extends ChangeNotifier {
  List<String> item = <String>['Assam', 'Up', 'Uk', 'Bihar'];
  String defaultval = 'Bihar';

  selectval(String? newvalue) {
    defaultval = newvalue!;
    notifyListeners();
  }
}
