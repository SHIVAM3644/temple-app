import 'dart:convert';


import 'package:flutter/widgets.dart';
import 'package:temple_app/MODEL/templelistingmodel.dart';
import 'package:temple_app/modules/screens/temple_listing_screen/service/temple.service.dart';

class TempleController extends ChangeNotifier {
  TempleService _service = TempleService();

  TempleModel? _selectedTemple;

  TempleModel? get selectedTemple => _selectedTemple;

  set selectedTemple(TempleModel? value) {
    _selectedTemple = value;
    notifyListeners();
  }

  List<TempleModel> _temples = [];

  List<TempleModel> get temples => _temples;

  set temples(List<TempleModel> value) {
    _temples = List.from(value);
    notifyListeners();
  }

  Future<void> getTemples({required int page}) async {
    try {
      final result = await _service.getTemples(page: page);
      if (page == 1) {
        temples = templeModelFromJson(jsonEncode(result['items']));
      } else {
        temples = temples + templeModelFromJson(jsonEncode(result['items']));
      }
    } catch (e) {
      rethrow;
    }
  }
}
