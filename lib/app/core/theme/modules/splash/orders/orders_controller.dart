import 'package:get/get.dart';
import '../../../../../../app/core/theme/data/models/product_model.dart';
import '../../../../../../app/core/theme/data/models/services/firebase_service.dart';

class OrdersController extends GetxController {
  final FirebaseService _firebaseService = Get.find();

  final orders = <Order>[].obs;
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    _loadOrders();
  }

  void _loadOrders() {
    final userId = _firebaseService.currentUser!.uid;
    _firebaseService.getUserOrders(userId).listen((orderList) {
      orders.value = orderList;
      isLoading.value = false;
    });
  }
}