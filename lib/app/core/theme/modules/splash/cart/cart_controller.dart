import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../../app/core/theme/data/models/product_model.dart';
import '../../../../../../app/core/theme/data/models/services/firebase_service.dart';
import '../../../../../../app/core/theme/routes/app_pages.dart';

class CartController extends GetxController {
  final FirebaseService _firebaseService = Get.find();

  final cartItems = <CartItem>[].obs;
  final isPlacingOrder = false.obs;

  double get totalAmount {
    return cartItems.fold(0, (sum, item) => sum + item.totalPrice);
  }

  int get totalItems {
    return cartItems.fold(0, (sum, item) => sum + item.quantity);
  }

  void addToCart(Product product) {
    final existingIndex = cartItems.indexWhere(
          (item) => item.product.id == product.id,
    );

    if (existingIndex >= 0) {
      cartItems[existingIndex].quantity++;
      cartItems.refresh();
    } else {
      cartItems.add(CartItem(product: product));
    }
  }

  void removeFromCart(Product product) {
    cartItems.removeWhere((item) => item.product.id == product.id);
  }

  void increaseQuantity(Product product) {
    final index = cartItems.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      cartItems[index].quantity++;
      cartItems.refresh();
    }
  }

  void decreaseQuantity(Product product) {
    final index = cartItems.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      if (cartItems[index].quantity > 1) {
        cartItems[index].quantity--;
        cartItems.refresh();
      } else {
        removeFromCart(product);
      }
    }
  }

  void clearCart() {
    cartItems.clear();
  }

  Future<void> placeOrder() async {
    if (cartItems.isEmpty) return;

    try {
      isPlacingOrder.value = true;

      final user = _firebaseService.currentUser;
      final userData = await _firebaseService.getUserData(user!.uid);

      final order = Order(
        id: '',
        userId: user.uid,
        userName: userData?.name ?? 'Unknown',
        userEmail: userData?.email ?? '',
        items: cartItems.map((item) => OrderItem(
          productId: item.product.id,
          productName: item.product.name,
          price: item.product.price,
          quantity: item.quantity,
          imageUrl: item.product.imageUrl,
        )).toList(),
        totalAmount: totalAmount,
        status: 'pending',
        createdAt: DateTime.now(),
      );

      await _firebaseService.placeOrder(order);

      clearCart();

      Get.snackbar(
        'Success',
        'Order placed successfully!',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );

      Get.offNamed(Routes.ORDERS);
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to place order: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isPlacingOrder.value = false;
    }
  }
}
