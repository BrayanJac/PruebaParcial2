import 'dart:convert';
import 'package:http/http.dart' as http;

import 'base_datasource.dart';

class PersonApiDatasource implements BaseDatasource {
  final String endpoint = "https://ghibliapi.vercel.app/people";

  @override
  Future<List<dynamic>> getData() async {
    final response = await http.get(Uri.parse(endpoint));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Error al obtener personas");
    }
  }
}
