import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:week_tow/API/product_model.dart';

class FavoritesCubit extends Cubit<List<ProductModel>> {
  FavoritesCubit() : super([]);

  bool isFavorite(int id) => state.any((p) => p.id == id);

  void addFavorite(ProductModel product) {
    if (!isFavorite(product.id)) {
      emit(List.from(state)..add(product));
    }
  }

  void removeFavorite(int id) {
    emit(state.where((p) => p.id != id).toList());
  }

  void toggleFavorite(ProductModel product) {
    if (isFavorite(product.id)) {
      removeFavorite(product.id);
    } else {
      addFavorite(product);
    }
  }
}
