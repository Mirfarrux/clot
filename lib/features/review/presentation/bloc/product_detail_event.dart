part of 'product_detail_bloc.dart';

abstract class ProductDetailEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class SelectSizeEvent extends ProductDetailEvent {
  final String size;
  SelectSizeEvent(this.size);
  @override
  List<Object?> get props => [size];
}

class SelectColorEvent extends ProductDetailEvent {
  final String color;
  SelectColorEvent(this.color);
  @override
  List<Object?> get props => [color];
}

class ChangeQuantityEvent extends ProductDetailEvent {
  final bool isIncrease;
  ChangeQuantityEvent(this.isIncrease);
  @override
  List<Object?> get props => [isIncrease];
}

class ToggleFavoriteEvent extends ProductDetailEvent {}

class PageChangedEvent extends ProductDetailEvent {
  final int index;
  PageChangedEvent(this.index);
  @override
  List<Object?> get props => [index];
}

class ToggleBottomSheetEvent extends ProductDetailEvent {}
