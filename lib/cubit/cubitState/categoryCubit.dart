import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repository/categoryRepository.dart';
import '../authState/categoryState.dart';

class CategoryCubit extends Cubit<CategoryState> {
  final CategoryRepository _repository;

  CategoryCubit({required CategoryRepository repository})
      : _repository = repository,
        super(CategoryState.initial());

  Future<void> fetchHomeCategories() async {
    if (state.status == CategoryStatus.loading) return;

    emit(state.copyWith(status: CategoryStatus.loading));

    try {
      final response = await _repository.getHomeCategories();

      if (response.data.isNotEmpty) {
        emit(state.copyWith(
          status: CategoryStatus.success,
          categories: response.data,
        ));
      } else {
        emit(state.copyWith(
          status: CategoryStatus.empty,
          message: 'No categories available at the moment',
        ));
      }
    } catch (e) {
      emit(state.copyWith(
        status: CategoryStatus.failure,
        message: e.toString(),
      ));
    }
  }
  @override
  Future<void> close() {
    _repository.dispose();
    return super.close();
  }
}