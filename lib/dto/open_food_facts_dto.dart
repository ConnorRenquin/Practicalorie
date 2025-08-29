import 'package:http/http.dart' as http;

class OpenFoodFactsDto {
  Future<http.Response> getItemByBarcode(int barCode) {
    return http.get(
      Uri.parse('https://world.openfoodfacts.net/api/v2/product/$barCode'),
    );
  }
}
