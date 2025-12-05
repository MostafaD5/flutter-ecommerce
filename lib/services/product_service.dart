import 'package:ecommerce_app/configs/app_config.dart';
import 'package:http/http.dart' as http;

import '../models/product_model.dart';

class ProductService {
  Future<List<ProductModel>> fetchProductData() async {
    var url = Uri.https(AppConfig().baseUrl, AppConfig().productUrl);
    var response = await http.get(url);
    if (response.statusCode == 200) {
      List<ProductModel> products = productModelFromJson(response.body);
      return products;
    } else {
      return [];
    }
  }
}
