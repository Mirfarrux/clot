import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_event.dart';
import 'home_state.dart';
import '../../domain/usecases/get_products.dart';
import '../../domain/usecases/get_categories.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/category.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetProducts getProducts;
  final GetCategories getCategories;

  HomeBloc(this.getProducts, this.getCategories) : super(const HomeState()) {
    // 🔹 1. Home ekrani yuklanganda ishlaydigan event
    on<LoadHomeData>(_onLoadHomeData);

    // 🔹 2. Mahsulotlar yangilanganda
    on<_ProductsUpdated>((event, emit) {
      emit(state.copyWith(products: event.products, loading: false));
    });

    // 🔹 3. Kategoriyalar yangilanganda
    on<_CategoriesUpdated>((event, emit) {
      emit(state.copyWith(categories: event.categories, loading: false));
    });
  }

  Future<void> _onLoadHomeData(
      LoadHomeData event, Emitter<HomeState> emit) async {
    emit(state.copyWith(loading: true, error: null));

    try {
      // 🔹 Streamlarni kuzatish — real vaqtda yangilanadi
      getProducts().listen((products) {
        add(_ProductsUpdated(products));
      });

      getCategories().listen((categories) {
        add(_CategoriesUpdated(categories));
      });
    } catch (e) {
      emit(state.copyWith(error: e.toString(), loading: false));
    }
  }
}

// 🔸 Ichki eventlar (faqat shu faylda ishlatiladi)
class _ProductsUpdated extends HomeEvent {
  final List<Product> products;
  _ProductsUpdated(this.products);
}

class _CategoriesUpdated extends HomeEvent {
  final List<Category> categories;
  _CategoriesUpdated(this.categories);
}
