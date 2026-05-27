import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../repository/productRepositry.dart';
import '../authState/productState.dart';

class ProductCubit extends Cubit<ProductState> {
  final ProductRepository repository;

  ProductCubit(this.repository) : super(ProductLoading());

  // Existing methods
  void getProducts() async {
    try {
      final products = await repository.fetchProducts();
      emit(ProductLoaded(products));
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }

  void getBestsellerProducts() async {
    emit(ProductLoading());
    try {
      final products = await repository.fetchBestsellers();
      emit(ProductLoaded(products));
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }

  // --- Shared Preferences Logic ---

  Future<void> addToCart(dynamic product) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> cartList = prefs.getStringList('cart_items') ?? [];

    String productData = jsonEncode(product.toJson());

    cartList.add(productData);
    await prefs.setStringList('cart_items', cartList);

    print("Item added to SharedPreferences");
  }

  // Useful for the Cart Screen to check if items exist
  Future<List<dynamic>> getSavedCart() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> cartList = prefs.getStringList('cart_items') ?? [];

    // Convert strings back to objects (Mapping depends on your Product Model)
    return cartList.map((item) => jsonDecode(item)).toList();
  }
}