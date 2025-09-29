import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product_model.dart';

class ProductRemoteDataSource {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<List<ProductModel>> getAllProducts() async {
    final snapshot = await _db.collection("products").get();
    return snapshot.docs
        .map((doc) => ProductModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  Future<List<ProductModel>> getProductsByCategory(String categoryId) async {
    final snapshot = await _db
        .collection("products")
        .where("categoryId", isEqualTo: categoryId)
        .get();
    return snapshot.docs
        .map((doc) => ProductModel.fromMap(doc.data(), doc.id))
        .toList();
  }
}
