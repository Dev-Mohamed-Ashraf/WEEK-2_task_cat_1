import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:week_tow/API/api_service.dart';
import 'package:week_tow/API/product_model.dart';

abstract class ProductsEvent {}

class FetchProducts extends ProductsEvent {}

abstract class ProductsState {}

class ProductsInitial extends ProductsState {}

class ProductsLoading extends ProductsState {}

class ProductsLoaded extends ProductsState {
  final List<ProductModel> products;
  ProductsLoaded(this.products);
}

class ProductsError extends ProductsState {
  final String message;
  ProductsError(this.message);
}

class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  final DioService _apiService = DioService();

  ProductsBloc() : super(ProductsInitial()) {
    on<FetchProducts>(_onFetchProducts);
  }

  Future<void> _onFetchProducts(
    FetchProducts event,
    Emitter<ProductsState> emit,
  ) async {
    emit(ProductsLoading());
    try {
      final products = await _apiService.getProducts();
      emit(ProductsLoaded(products));
    } catch (e) {
      emit(ProductsError(e.toString()));
    }
  }
}
