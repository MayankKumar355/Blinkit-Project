
// States
import 'package:dowld/modal/groceryModal.dart';

abstract class GroceryState {}
class GroceryInitial extends GroceryState {}
class GroceryLoading extends GroceryState {}
class GroceryLoaded extends GroceryState {
  final List<GroceryModal> categories;
  GroceryLoaded(this.categories);
}
class GroceryError extends GroceryState {
  final String message;
  GroceryError(this.message);
}
