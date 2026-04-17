import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:quotes/models/quote.dart';

class ApiService {
  static const String baseUrl = "https://69c222907518bf8facbd5a29.mockapi.io/quotes";

  static Future<List<Quote>> fetchQuotes() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);

      return data.map((
        e) => Quote(
        id: int.tryParse(e['id'].toString()) ?? 0,
        text: e['text'],
        author: e['author'],
      )).toList();
    } else {
      throw Exception("Failed to load quotes");
    }
  }
}