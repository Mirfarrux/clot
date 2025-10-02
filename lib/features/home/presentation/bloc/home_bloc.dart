import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_event.dart';
import 'home_state.dart';
import '../../domain/usecases/get_products.dart';
import '../../domain/usecases/get_categories.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetProducts getProducts;
  final GetCategories getCategories;

  HomeBloc(this.getProducts, this.getCategories) : super(const HomeState()) {
    on<LoadHomeData>(_onLoadHomeData);
  }

  void _onLoadHomeData(LoadHomeData event, Emitter<HomeState> emit) {
    emit(state.copyWith(loading: true));

    getProducts().listen((products) {
      emit(state.copyWith(products: products, loading: false));
    }, onError: (e) {
      emit(state.copyWith(error: e.toString(), loading: false));
    });

    getCategories().listen((categories) {
      emit(state.copyWith(categories: categories, loading: false));
    }, onError: (e) {
      emit(state.copyWith(error: e.toString(), loading: false));
    });
  }
}
