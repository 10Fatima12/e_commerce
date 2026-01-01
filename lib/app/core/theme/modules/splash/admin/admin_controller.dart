import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../../app/core/theme/data/models/services/firebase_service.dart';
import '../../../../../../app/core/theme/routes/app_pages.dart';
import '../../../../../../app/core/theme/data/models/services/sample_data_service.dart';

class AdminController extends GetxController {
  final FirebaseService _firebaseService = Get.find();
  final SampleDataService _sampleDataService = SampleDataService();

  final totalProducts = 0.obs;
  final totalOrders = 0.obs;

  @override
  void onInit() {
    super.onInit();
    _loadStatistics();
  }

  void _loadStatistics() {
    _firebaseService.getProducts().listen((products) {
      totalProducts.value = products.length;
    });

    _firebaseService.getAllOrders().listen((orders) {
      totalOrders.value = orders.length;
    });
  }

  void logout() async {
    await _firebaseService.signOut();
    Get.offAllNamed(Routes.LOGIN);
  }

  Future<void> addSampleProducts() async {
    Get.defaultDialog(
      title: 'Add Sample Products',
      middleText: 'This will add  sample products to your store. Continue?',
      textConfirm: 'Yes, Add',
      textCancel: 'Cancel',
      confirmTextColor: Colors.white,
      onConfirm: () async {
        Get.back();
        Get.dialog(
          const Center(
            child: Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 16),
                    Text('Adding sample products...'),
                  ],
                ),
              ),
            ),
          ),
          barrierDismissible: false,
        );

        await _sampleDataService.addSampleProducts();

        Get.back();
        Get.snackbar(
          'Success',
          'Sample products added successfully!',
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
      },
    );
  }
}

