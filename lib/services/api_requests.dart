import 'dart:convert';

import 'package:http/http.dart';

class ApiRequests {
  Future postData(String url, Map map) async {
    var response = await post(
      url,
      body: json.encode(map),
      headers: {'Content-Type': 'application/json'},
    );
    return response;
  }

  Future<List> getData(String url) async {
    var response = await get(url);
    var data = json.decode(response.body);

    return data;
  }

}
