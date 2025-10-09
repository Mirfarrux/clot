import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'product_detail_event.dart';
part 'product_detail_state.dart';

class ProductDetailBloc extends Bloc<ProductDetailEvent, ProductDetailState> {
  ProductDetailBloc() : super(ProductDetailState.initial()) {
    on<SelectSizeEvent>((event, emit) {
      emit(state.copyWith(selectedSize: event.size));
    });

    on<SelectColorEvent>((event, emit) {
      emit(state.copyWith(selectedColor: event.color));
    });

    on<ChangeQuantityEvent>((event, emit) {
      final newCount = (event.isIncrease)
          ? state.count + 1
          : (state.count > 1 ? state.count - 1 : 1);
      emit(state.copyWith(count: newCount));
    });

    on<ToggleFavoriteEvent>((event, emit) {
      emit(state.copyWith(isFavorite: !state.isFavorite));
    });

    on<PageChangedEvent>((event, emit) {
      emit(state.copyWith(pageIndex: event.index));
    });

    on<ToggleBottomSheetEvent>((event, emit) {
      emit(state.copyWith(isBottomSheetOpen: !state.isBottomSheetOpen));
    });
  }
}
