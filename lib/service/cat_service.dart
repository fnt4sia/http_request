import 'dart:convert';

import 'package:http_request/model/cat_model.dart';
import 'package:http/http.dart' as http;

class CatService {
  final String baseUrl = "https://catfact.ninja/breeds";

  Future<List<CatModel>> fetchCatData() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      final result = jsonDecode(response.body);
      final catData = result['data'];

      List<CatModel> listCatModel = [];
      for (var cat in catData) {
        CatModel catModel = CatModel(
          breed: cat['breed'],
          country: cat['country'],
          origin: cat['origin'],
          coat: cat['coat'],
          pattern: cat['pattern'],
        );
        listCatModel.add(catModel);
      }
      return listCatModel;
    }

    return [];
  }
}
