import 'package:equatable/equatable.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/category.dart';

class HomeState extends Equatable {
  final List<Product> products;
  final List<Category> categories;
  final bool loading;
  final String? error;

  const HomeState({
    this.products = const [],
    this.categories = const [],
    this.loading = false,
    this.error,
  });

  HomeState copyWith({
    List<Product>? products,
    List<Category>? categories,
    bool? loading,
    String? error,
  }) {
    return HomeState(
      products: products ?? this.products,
      categories: categories ?? this.categories,
      loading: loading ?? this.loading,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [products, categories, loading, error];
}
