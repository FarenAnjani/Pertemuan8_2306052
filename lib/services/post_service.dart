import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post_model.dart';

class PostService {
  //membuat function getPosts()
  static Future<List<PostModel>> getPosts() async {
    //membuat variabel untuk memanggil link api
    final res = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/posts')
    );
    //pengkondisian jika berhasil mengambil data
    if(res.statusCode == 200) {
      List data = jsonDecode(res.body);
      return data.map((e) => PostModel.fromJson(e)).toList();
    } 
    //pengkondisian jika gagal mengambil data
    else {
      throw Exception('Gagal mengambil data');
    }
  }
}