import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post.dart';
import '../config/constants.dart';

class RestService {
  Future<List<Post>> fetchPosts() async {
    try {
      final response = await http.get(
        Uri.parse('${AppConstants.restBaseUrl}/posts'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> body = jsonDecode(response.body);
        return body.map((dynamic item) => Post.fromJson(item)).toList();
      } else {
        throw Exception('Error al cargar los posts: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de red: $e');
    }
  }
}
