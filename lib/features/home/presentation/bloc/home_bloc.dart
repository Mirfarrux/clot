import 'package:clot/features/home/domain/entities/category.dart';
import 'package:clot/features/home/domain/entities/product.dart';
import 'package:clot/features/home/domain/usecases/get_categories.dart';
import 'package:clot/features/home/domain/usecases/get_products.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetProducts getProducts;
  final GetCategories getCategories;

  HomeBloc(this.getProducts, this.getCategories) : super(const HomeState()) {
    on<LoadHomeData>(_onLoadHomeData);

    on<ProductsUpdated>((event, emit) {
      emit(state.copyWith(products: event.products, loading: false));
    });

    on<CategoriesUpdated>((event, emit) {
      emit(state.copyWith(categories: event.categories, loading: false));
    });
  }

  Future<void> _onLoadHomeData(
      LoadHomeData event, Emitter<HomeState> emit) async {
    emit(state.copyWith(loading: true, error: null));

    try {
      getProducts().listen((products) {
        add(ProductsUpdated(products));
      });

      getCategories().listen((categories) {
        add(CategoriesUpdated(categories));
      });
    } catch (e) {
      emit(state.copyWith(error: e.toString(), loading: false));
    }
  }
}

class ProductsUpdated extends HomeEvent {
  final List<Product> products;
  const ProductsUpdated(this.products);
}

class  CategoriesUpdated extends HomeEvent {
  final List<Category> categories;
  const CategoriesUpdated(this.categories);
}
