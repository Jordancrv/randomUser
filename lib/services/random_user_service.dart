import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/random_user.dart';

class RandomUserService {

  Future<RandomUser> obtenerUsuario() async {
    final url = Uri.parse('https://randomuser.me/api/');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return RandomUser.fromJson(data);
    } else {
      throw Exception('Error al cargar usuario');
    }
  }
}





