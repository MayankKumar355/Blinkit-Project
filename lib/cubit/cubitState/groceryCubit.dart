import 'package:dowld/cubit/authState/groceryState.dart';
import 'package:dowld/repository/groceryRepository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GroceryCubit extends Cubit<GroceryState> {
  final GroceryRepository repository;

  GroceryCubit(this.repository) : super(GroceryInitial());

  Future<void> getGrocery() async {
    try {
      emit(GroceryLoading());
      final categories = await repository.fetchGrocery();

      print("Cubit received items: ${categories.length}"); // Debugging

      if (categories.isEmpty) {
        // Agar yahan aa raha hai, toh API sach mein khali data bhej rahi hai
        emit(GroceryError("API se koi data nahi mila (Empty List)"));
      } else {
        emit(GroceryLoaded(categories));
      }
    } catch (e) {
      emit(GroceryError(e.toString()));
    }
  }
}