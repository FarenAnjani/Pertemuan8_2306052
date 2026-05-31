import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/photo_model.dart';

class PhotoService {
  static Future<List<PhotoModel>> getPhotos() async {
    final res = await http.get(
      Uri.parse('https://picsum.photos/v2/list?page=2&limit=100'),
    );
    if (res.statusCode == 200) {
      List data = jsonDecode(res.body);
      return data.map((e) => PhotoModel.fromJson(e)).toList();
    } else {
      throw Exception('Gagal mengambil data foto');
    }
  }
}