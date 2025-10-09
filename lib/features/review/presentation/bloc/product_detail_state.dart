part of 'product_detail_bloc.dart';

class ProductDetailState extends Equatable {
  final String selectedSize;
  final String selectedColor;
  final int count;
  final bool isFavorite;
  final bool isBottomSheetOpen;
  final int pageIndex;

  const ProductDetailState({
    required this.selectedSize,
    required this.selectedColor,
    required this.count,
    required this.isFavorite,
    required this.isBottomSheetOpen,
    required this.pageIndex,
  });

  factory ProductDetailState.initial() => const ProductDetailState(
        selectedSize: "M",
        selectedColor: "",
        count: 1,
        isFavorite: false,
        isBottomSheetOpen: false,
        pageIndex: 0,
      );

  ProductDetailState copyWith({
    String? selectedSize,
    String? selectedColor,
    int? count,
    bool? isFavorite,
    bool? isBottomSheetOpen,
    int? pageIndex,
  }) {
    return ProductDetailState(
      selectedSize: selectedSize ?? this.selectedSize,
      selectedColor: selectedColor ?? this.selectedColor,
      count: count ?? this.count,
      isFavorite: isFavorite ?? this.isFavorite,
      isBottomSheetOpen: isBottomSheetOpen ?? this.isBottomSheetOpen,
      pageIndex: pageIndex ?? this.pageIndex,
    );
  }

  @override
  List<Object?> get props =>
      [selectedSize, selectedColor, count, isFavorite, isBottomSheetOpen, pageIndex];
}
