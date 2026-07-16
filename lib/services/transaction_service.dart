import 'dart:convert';

import 'package:http/http.dart' as http;

class TransactionService {

  static Future<List<dynamic>> getTransactions(
      int userId) async {

    final response = await http.get(

      Uri.parse(
        'http://192.168.137.1:8080/api/transactions/$userId',
      ),
    );

    return jsonDecode(response.body);
  }
  static Future<bool> addTransaction({

  required int userId,
  required int categoryId,
  required int amount,
  required String note,

}) async {

  final response = await http.post(

    Uri.parse(
      'http://192.168.137.1:8080/api/transactions',
    ),

    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    },

    body: jsonEncode({

      'user_id': userId,
      'category_id': categoryId,
      'amount': amount,
      'note': note,

    }),
  );

  final data = jsonDecode(response.body);

  return data['success'];
}
}

