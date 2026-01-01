import 'package:get/get.dart';
import '../../../../../../app/core/theme/data/models/product_model.dart';
import '../cart/cart_controller.dart';

class ProductDetailController extends GetxController {
  final CartController _cartController = Get.find();

  late Product product;

  @override
  void onInit() {
    super.onInit();
    product = Get.arguments as Product;
  }

  void addToCart() {
    _cartController.addToCart(product);
    Get.back();
    Get.snackbar(
      'Success',
      '${product.name} added to cart',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}