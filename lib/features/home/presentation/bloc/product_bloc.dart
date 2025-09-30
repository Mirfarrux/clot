import 'package:clot/features/home/domain/entities/product.dart';
import 'package:clot/features/home/domain/usecases/get_products.dart';
import 'package:clot/features/home/domain/usecases/get_products_by_category.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final GetProducts getProducts;
  final GetProductsByCategory getProductsByCategory;

  ProductBloc({
    required this.getProducts,
    required this.getProductsByCategory,
  }) : super(ProductInitial()) {
    // Barcha mahsulotlar
    on<LoadAllProducts>((event, emit) async {
      emit(ProductLoading());
      try {
        final products = await getProducts();
        emit(ProductLoaded(products));
      } catch (e) {
        emit(ProductError('Xatolik: ${e.toString()}'));
      }
    });

    // Flash Sale mahsulotlar
    on<LoadFlashSaleProducts>((event, emit) async {
      emit(ProductLoading());
      try {
        final products = await getProducts();
        final flashSales = products.where((p) => p.isFlashSale).toList();
        emit(ProductLoaded(flashSales));
      } catch (e) {
        emit(ProductError('Xatolik: ${e.toString()}'));
      }
    });

    // Kategoriya bo‘yicha mahsulotlar
    on<LoadProductsByCategory>((event, emit) async {
      emit(ProductLoading());
      try {
        final products = await getProductsByCategory(event.categoryId);
        emit(ProductLoaded(products));
      } catch (e) {
        emit(ProductError('Xatolik: ${e.toString()}'));
      }
    });
  }
}
