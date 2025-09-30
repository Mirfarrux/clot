part of 'product_bloc.dart';

abstract class ProductEvent {}

class LoadAllProducts extends ProductEvent {}

class LoadProductsByCategory extends ProductEvent {
  final String categoryId;

  LoadProductsByCategory(this.categoryId);
  
}

class LoadFlashSaleProducts extends ProductEvent {}

