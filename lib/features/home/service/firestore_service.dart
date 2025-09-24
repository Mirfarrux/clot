import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/category_model.dart';
import '../model/product_list_model.dart';
import '../model/product_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<List<CategoryModel>> getCategories() async {
    try {
      final snapshot = await _db.collection('categories').get();
      return snapshot.docs
          .map((doc) => CategoryModel.fromMap(doc.data(), doc.id))
          .toList();
    } catch (e, st) {
      log('getCategories error: $e\n$st');
      rethrow;
    }
  }

  Future<List<ProductListModel>> getProductsByCategory(String categoryId) async {
    try {
      final snapshot = await _db
          .collection('all_products')
          .where('categoryId', isEqualTo: categoryId)
          .get();

      return snapshot.docs
          .map((doc) => ProductListModel.fromMap(doc.data(), doc.id))
          .toList();
    } catch (e, st) {
      log('getProductsByCategory error: $e\n$st');
      rethrow;
    }
  }
  Future<List<ProductModel>> getAllProducts() async {
    try {
      final snapshot = await _db.collection('all_products').get();
      final products = snapshot.docs
          .map((doc) => ProductModel.fromMap(doc.data(), doc.id))
          .toList();

      log("All products: ${products.length}");
      return products;
    } catch (e, st) {
      log('getAllProducts error: $e\n$st');
      rethrow;
    }
  }
}
