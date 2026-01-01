import 'package:cloud_firestore/cloud_firestore.dart';

class SampleDataService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Ye function ek baar call karein sample products add karne ke liye
  Future<void> addSampleProducts() async {
    try {
      // Check if products already exist
      final snapshot = await _firestore.collection('products').limit(1).get();
      if (snapshot.docs.isNotEmpty) {
        print('Products already exist, skipping sample data');
        return;
      }

      // Sample products with free image URLs from Unsplash - Total 22 Products
      final sampleProducts = [
        {
          'name': 'Wireless Headphones',
          'description': 'Premium noise-cancelling wireless headphones with 30-hour battery life. Crystal clear sound quality.',
          'price': 89.99,
          'category': 'Electronics',
          'imageUrl': 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=500',
          'createdAt': FieldValue.serverTimestamp(),
        },
        {
          'name': 'Smart Watch',
          'description': 'Fitness tracking smartwatch with heart rate monitor, GPS, and water resistance.',
          'price': 199.99,
          'category': 'Electronics',
          'imageUrl': 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=500',
          'createdAt': FieldValue.serverTimestamp(),
        },
        {
          'name': 'Laptop Backpack',
          'description': 'Durable laptop backpack with multiple compartments. Fits up to 15.6 inch laptops.',
          'price': 45.99,
          'category': 'Electronics',
          'imageUrl': 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500',
          'createdAt': FieldValue.serverTimestamp(),
        },
        {
          'name': 'Running Shoes',
          'description': 'Lightweight running shoes with excellent cushioning and breathable mesh upper.',
          'price': 79.99,
          'category': 'Sports',
          'imageUrl': 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500',
          'createdAt': FieldValue.serverTimestamp(),
        },
        {
          'name': 'Cotton T-Shirt',
          'description': 'Comfortable 100% cotton t-shirt. Available in multiple colors.',
          'price': 24.99,
          'category': 'Clothing',
          'imageUrl': 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=500',
          'createdAt': FieldValue.serverTimestamp(),
        },
        {
          'name': 'Denim Jacket',
          'description': 'Classic denim jacket with modern fit. Perfect for casual wear.',
          'price': 69.99,
          'category': 'Clothing',
          'imageUrl': 'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=500',
          'createdAt': FieldValue.serverTimestamp(),
        },
        {
          'name': 'Programming Book',
          'description': 'Learn Flutter and Dart from scratch. Complete guide for beginners.',
          'price': 39.99,
          'category': 'Books',
          'imageUrl': 'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?w=500',
          'createdAt': FieldValue.serverTimestamp(),
        },
        {
          'name': 'Cookbook',
          'description': 'Delicious recipes from around the world. Over 200 recipes included.',
          'price': 29.99,
          'category': 'Books',
          'imageUrl': 'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=500',
          'createdAt': FieldValue.serverTimestamp(),
        },
        {
          'name': 'Indoor Plant',
          'description': 'Beautiful indoor plant with ceramic pot. Easy to maintain.',
          'price': 34.99,
          'category': 'Home & Garden',
          'imageUrl': 'https://images.unsplash.com/photo-1485955900006-10f4d324d411?w=500',
          'createdAt': FieldValue.serverTimestamp(),
        },
        {
          'name': 'LED Desk Lamp',
          'description': 'Adjustable LED desk lamp with touch control and USB charging port.',
          'price': 42.99,
          'category': 'Home & Garden',
          'imageUrl': 'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?w=500',
          'createdAt': FieldValue.serverTimestamp(),
        },
        {
          'name': 'Yoga Mat',
          'description': 'Non-slip yoga mat with carrying strap. Perfect for home workouts.',
          'price': 29.99,
          'category': 'Sports',
          'imageUrl': 'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=500',
          'createdAt': FieldValue.serverTimestamp(),
        },
        {
          'name': 'Water Bottle',
          'description': 'Stainless steel insulated water bottle. Keeps drinks cold for 24 hours.',
          'price': 24.99,
          'category': 'Sports',
          'imageUrl': 'https://images.unsplash.com/photo-1602143407151-7111542de6e8?w=500',
          'createdAt': FieldValue.serverTimestamp(),
        },
        {
          'name': 'Bluetooth Speaker',
          'description': 'Portable waterproof Bluetooth speaker with 360° surround sound and 12-hour playtime.',
          'price': 59.99,
          'category': 'Electronics',
          'imageUrl': 'https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?w=500',
          'createdAt': FieldValue.serverTimestamp(),
        },
        {
          'name': 'Gaming Mouse',
          'description': 'RGB gaming mouse with 7 programmable buttons and adjustable DPI up to 16000.',
          'price': 39.99,
          'category': 'Electronics',
          'imageUrl': 'https://images.unsplash.com/photo-1527814050087-3793815479db?w=500',
          'createdAt': FieldValue.serverTimestamp(),
        },
        {
          'name': 'Casual Sneakers',
          'description': 'Comfortable canvas sneakers perfect for everyday wear. Multiple colors available.',
          'price': 49.99,
          'category': 'Clothing',
          'imageUrl': 'https://images.unsplash.com/photo-1525966222134-fcfa99b8ae77?w=500',
          'createdAt': FieldValue.serverTimestamp(),
        },
        {
          'name': 'Leather Wallet',
          'description': 'Premium genuine leather wallet with RFID protection and multiple card slots.',
          'price': 34.99,
          'category': 'Clothing',
          'imageUrl': 'https://images.unsplash.com/photo-1627123424574-724758594e93?w=500',
          'createdAt': FieldValue.serverTimestamp(),
        },
        {
          'name': 'Motivational Book',
          'description': 'Bestselling self-help book for personal growth and success. Life-changing insights.',
          'price': 19.99,
          'category': 'Books',
          'imageUrl': 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500',
          'createdAt': FieldValue.serverTimestamp(),
        },
        {
          'name': 'Mystery Novel',
          'description': 'Gripping thriller novel that will keep you on the edge of your seat.',
          'price': 24.99,
          'category': 'Books',
          'imageUrl': 'https://images.unsplash.com/photo-1621351183012-e2f9972dd9bf?w=500',
          'createdAt': FieldValue.serverTimestamp(),
        },
        {
          'name': 'Ceramic Vase',
          'description': 'Handcrafted ceramic vase with modern minimalist design. Perfect home decor.',
          'price': 44.99,
          'category': 'Home & Garden',
          'imageUrl': 'https://images.unsplash.com/photo-1578500494198-246f612d3b3d?w=500',
          'createdAt': FieldValue.serverTimestamp(),
        },
        {
          'name': 'Wall Clock',
          'description': 'Silent wall clock with wooden frame. Adds elegance to any room.',
          'price': 32.99,
          'category': 'Home & Garden',
          'imageUrl': 'https://images.unsplash.com/photo-1563861826100-9cb868fdbe1c?w=500',
          'createdAt': FieldValue.serverTimestamp(),
        },
        {
          'name': 'Resistance Bands Set',
          'description': 'Professional resistance bands set with 5 different strength levels for full body workout.',
          'price': 27.99,
          'category': 'Sports',
          'imageUrl': 'https://images.unsplash.com/photo-1598289431512-b97b0917affc?w=500',
          'createdAt': FieldValue.serverTimestamp(),
        },
        {
          'name': 'Tennis Racket',
          'description': 'Lightweight aluminum tennis racket with comfortable grip. Suitable for beginners.',
          'price': 89.99,
          'category': 'Sports',
          'imageUrl': 'https://images.unsplash.com/photo-1622279457486-62dcc4a431d6?w=500',
          'createdAt': FieldValue.serverTimestamp(),
        },
      ];

      // Add all products to Firestore
      for (var product in sampleProducts) {
        await _firestore.collection('products').add(product);
      }

      print('✅ Successfully added ${sampleProducts.length} sample products!');
    } catch (e) {
      print('❌ Error adding sample products: $e');
    }
  }

  // Admin ko manually call karne ke liye
  Future<void> clearAllProducts() async {
    try {
      final snapshot = await _firestore.collection('products').get();
      for (var doc in snapshot.docs) {
        await doc.reference.delete();
      }
      print('✅ All products deleted');
    } catch (e) {
      print('❌ Error deleting products: $e');
    }
  }
}