import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'admin_controller.dart';
import '../../../../../../app/core/theme/app_theme.dart';
import '../../../../../../app/core/theme/widgets/custom_button.dart';
import '../../../../../../app/core/theme/widgets/custom_text_field.dart';
import '../../../../../../app/core/theme/data/models/product_model.dart';
import '../../../../../../app/core/theme/data/models/services/firebase_service.dart';
import 'package:image_picker/image_picker.dart';

class ProductManagementView extends StatefulWidget {
  const ProductManagementView({super.key});

  @override
  State<ProductManagementView> createState() => _ProductManagementViewState();
}

class _ProductManagementViewState extends State<ProductManagementView> {
  final FirebaseService _firebaseService = Get.find();
  final products = <Product>[].obs;
  final isLoading = true.obs;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  void _loadProducts() {
    _firebaseService.getProducts().listen((productList) {
      products.value = productList;
      isLoading.value = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Management'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showProductDialog(null),
        icon: const Icon(Icons.add),
        label: const Text('Add Product'),
        backgroundColor: AppTheme.primaryColor,
      ),
      body: Obx(() {
        if (isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (products.isEmpty) {
          return const Center(
            child: Text('No products found. Add your first product!'),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: CachedNetworkImage(
                    imageUrl: product.imageUrl,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      color: Colors.grey[200],
                      child: const CircularProgressIndicator(),
                    ),
                  ),
                ),
                title: Text(
                  product.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('\$${product.price.toStringAsFixed(2)}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: AppTheme.primaryColor),
                      onPressed: () => _showProductDialog(product),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: AppTheme.errorColor),
                      onPressed: () => _deleteProduct(product),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }

  void _showProductDialog(Product? product) {
    final nameController = TextEditingController(text: product?.name);
    final descController = TextEditingController(text: product?.description);
    final priceController = TextEditingController(
      text: product?.price.toString() ?? '',
    );
    final categoryController = TextEditingController(text: product?.category);
    final imageUrl = (product?.imageUrl ?? '').obs;
    final isUploading = false.obs;
    final isSaving = false.obs;

    Get.dialog(
      Dialog(
        child: Container(
          width: Get.width > 600 ? 500 : Get.width * 0.9,
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product == null ? 'Add Product' : 'Edit Product',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                CustomTextField(
                  controller: nameController,
                  label: 'Product Name',
                  prefixIcon: Icons.shopping_bag,
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: descController,
                  label: 'Description',
                  prefixIcon: Icons.description,
                  maxLines: 3,
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: priceController,
                  label: 'Price',
                  prefixIcon: Icons.attach_money,
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: categoryController,
                  label: 'Category',
                  prefixIcon: Icons.category,
                ),
                const SizedBox(height: 16),
                Obx(() {
                  if (imageUrl.value.isNotEmpty) {
                    return Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: CachedNetworkImage(
                            imageUrl: imageUrl.value,
                            height: 150,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    );
                  }
                  return const SizedBox.shrink();
                }),
                Obx(() => OutlinedButton.icon(
                  onPressed: isUploading.value
                      ? null
                      : () async {
                    final picker = ImagePicker();
                    final image = await picker.pickImage(
                      source: ImageSource.gallery,
                    );
                    if (image != null) {
                      isUploading.value = true;
                      try {
                        final url = await _firebaseService.uploadImage(image);
                        imageUrl.value = url;
                      } catch (e) {
                        Get.snackbar('Error', 'Failed to upload image');
                      } finally {
                        isUploading.value = false;
                      }
                    }
                  },
                  icon: isUploading.value
                      ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                      : const Icon(Icons.image),
                  label: Text(imageUrl.value.isEmpty
                      ? 'Select Image'
                      : 'Change Image'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                  ),
                )),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Get.back(),
                      child: const Text('Cancel'),
                    ),
                    const SizedBox(width: 8),
                    Obx(() => ElevatedButton(
                      onPressed: isSaving.value
                          ? null
                          : () async {
                        if (!_validateInputs(
                          nameController.text,
                          priceController.text,
                          categoryController.text,
                          imageUrl.value,
                        )) return;

                        isSaving.value = true;
                        try {
                          final newProduct = Product(
                            id: product?.id ?? '',
                            name: nameController.text.trim(),
                            description: descController.text.trim(),
                            price: double.parse(priceController.text),
                            imageUrl: imageUrl.value,
                            category: categoryController.text.trim(),
                            createdAt: product?.createdAt ?? DateTime.now(),
                          );

                          if (product == null) {
                            await _firebaseService.addProduct(newProduct);
                          } else {
                            await _firebaseService.updateProduct(
                              product.id,
                              newProduct,
                            );
                          }

                          Get.back();
                          Get.snackbar(
                            'Success',
                            product == null
                                ? 'Product added successfully'
                                : 'Product updated successfully',
                            backgroundColor: Colors.green,
                            colorText: Colors.white,
                          );
                        } catch (e) {
                          Get.snackbar('Error', 'Failed to save product');
                        } finally {
                          isSaving.value = false;
                        }
                      },
                      child: isSaving.value
                          ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation(Colors.white),
                        ),
                      )
                          : const Text('Save'),
                    )),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  bool _validateInputs(String name, String price, String category, String imageUrl) {
    if (name.isEmpty) {
      Get.snackbar('Error', 'Please enter product name');
      return false;
    }
    if (price.isEmpty || double.tryParse(price) == null) {
      Get.snackbar('Error', 'Please enter valid price');
      return false;
    }
    if (category.isEmpty) {
      Get.snackbar('Error', 'Please enter category');
      return false;
    }
    if (imageUrl.isEmpty) {
      Get.snackbar('Error', 'Please select an image');
      return false;
    }
    return true;
  }

  void _deleteProduct(Product product) {
    Get.defaultDialog(
      title: 'Delete Product',
      middleText: 'Are you sure you want to delete ${product.name}?',
      textConfirm: 'Delete',
      textCancel: 'Cancel',
      confirmTextColor: Colors.white,
      buttonColor: AppTheme.errorColor,
      onConfirm: () async {
        try {
          await _firebaseService.deleteProduct(product.id);
          await _firebaseService.deleteImage(product.imageUrl);
          Get.back();
          Get.snackbar(
            'Success',
            'Product deleted successfully',
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
        } catch (e) {
          Get.snackbar('Error', 'Failed to delete product');
        }
      },
    );
  }
}