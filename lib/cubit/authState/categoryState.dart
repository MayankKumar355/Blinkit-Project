import 'package:equatable/equatable.dart';
import '../../modal/categryModal.dart';

enum CategoryStatus { initial, loading, success, empty, failure }

class CategoryState extends Equatable {
  final CategoryStatus status;
  final List<CategoryModel> categories;
  final String? message;

  const CategoryState({
    required this.status,
    this.categories = const [],
    this.message,
  });

  factory CategoryState.initial() {
    return const CategoryState(status: CategoryStatus.initial);
  }

  CategoryState copyWith({
    CategoryStatus? status,
    List<CategoryModel>? categories,
    String? message,
  }) {
    return CategoryState(
      status: status ?? this.status,
      categories: categories ?? this.categories,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, categories, message];
}