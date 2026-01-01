import 'package:get/get.dart';
import '../cart/cart_controller.dart';
import 'home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CartController>(() => CartController());
    Get.lazyPut<HomeController>(() => HomeController());
  }
}
