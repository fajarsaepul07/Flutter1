import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:latihan_satu/models/photo_model.dart';

class PhotoServices {
  static const String photoUrl = 'https://jsonplaceholder.typicode.com/photos';

  static Future<List<PhotoModel>> fetchPhotos() async {
    final response = await http.get(Uri.parse(photoUrl));

    if (response.statusCode == 200) {
      final List<dynamic> jsonData = json.decode(response.body);
      return jsonData.map((json) => PhotoModel.fromJson(json)).toList();
    } else {
      throw Exception('Gagal Load Data Photo');
    }
  }
}
