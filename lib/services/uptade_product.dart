import 'package:storeapp/helper/api.dart';
import 'package:storeapp/models/product_model.dart';

class UptadeProductService {
  Future<ProductModel> updateproduct({
    required String title,
    required String des,
    required String price,
    required String image,
    required String category,
    required int id,
  }) async {
    print('product id=$id');
    Map<String, dynamic> data = await Api().put(
      url: 'https://fakestoreapi.com/products/$id',
      body: {
        'title': title,
        'price': price,
        'description': des,
        'image': image,
        'category': category,
      },
    );
    return ProductModel.fromJson(data);
  }
}
