import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product_model.dart';
import '../models/category_model.dart';

abstract class HomeRemoteSource {
  Stream<List<ProductModel>> getProducts();
  Stream<List<CategoryModel>> getCategories();
}

class HomeRemoteSourceImpl implements HomeRemoteSource {
  final FirebaseFirestore firestore;
  HomeRemoteSourceImpl(this.firestore);

  @override
  Stream<List<ProductModel>> getProducts() {
    return firestore.collection("products").snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => ProductModel.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  @override
  Stream<List<CategoryModel>> getCategories() {
    return firestore.collection("categories").snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => CategoryModel.fromMap(doc.data(), doc.id))
          .toList();
    });
  }
}
