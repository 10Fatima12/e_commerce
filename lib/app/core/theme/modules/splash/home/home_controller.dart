import 'package:get/get.dart';
import '../../../../../../app/core/theme/data/models/product_model.dart';
import '../../../../../../app/core/theme/data/models/services/firebase_service.dart';
import '../../../../../../app/core/theme/routes/app_pages.dart';
import '../cart/cart_controller.dart';

class HomeController extends GetxController {
  final FirebaseService _firebaseService = Get.find();
  final CartController _cartController = Get.find();

  final products = <Product>[].obs;
  final filteredProducts = <Product>[].obs;
  final isLoading = true.obs;
  final selectedCategory = 'All'.obs;
  final searchQuery = ''.obs;

  final categories = <String>[
    'All',
    'Electronics',
    'Clothing',
    'Books',
    'Home & Garden',
    'Sports',
  ].obs;

  int get cartItemCount => _cartController.cartItems.length;

  @override
  void onInit() {
    super.onInit();
    _loadProducts();
  }

  void _loadProducts() {
    _firebaseService.getProducts().listen((productList) {
      products.value = productList;
      _applyFilters();
      isLoading.value = false;
    });
  }

  void searchProducts(String query) {
    searchQuery.value = query;
    _applyFilters();
  }

  void filterByCategory(String category) {
    selectedCategory.value = category;
    _applyFilters();
  }

  void _applyFilters() {
    var result = products.toList();

    if (selectedCategory.value != 'All') {
      result = result.where((p) => p.category == selectedCategory.value).toList();
    }

    if (searchQuery.value.isNotEmpty) {
      result = result.where((p) =>
      p.name.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
          p.description.toLowerCase().contains(searchQuery.value.toLowerCase())).toList();
    }

    filteredProducts.value = result;
  }

  void addToCart(Product product) {
    _cartController.addToCart(product);
    Get.snackbar(
      'Added to Cart',
      '${product.name} added to cart',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  void navigateToProductDetail(Product product) {
    Get.toNamed(Routes.PRODUCT_DETAIL, arguments: product);
  }

  void logout() async {
    await _firebaseService.signOut();
    Get.offAllNamed(Routes.LOGIN);
  }
}

