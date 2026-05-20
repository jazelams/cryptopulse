import 'dart:convert';
import 'package:http/http.dart' as http;

class CryptoService {

  Future<List<dynamic>> fetchCryptos() async {

    final url = Uri.parse(
      'https://api.coingecko.com/api/v3/coins/markets?vs_currency=usd'
      '&order=market_cap_desc'
      '&per_page=20'
      '&page=1'
      '&sparkline=false',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Error cargando cryptos');
    }
  }
}