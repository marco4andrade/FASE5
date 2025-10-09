import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/products/usecases/products_usecases.dart';
import 'categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  final GetCategories getCategories;
  CategoriesCubit({required this.getCategories}) : super(const CategoriesInitial());

  Future<void> load() async {
    emit(const CategoriesLoading());
    final result = await getCategories();
    result.fold(
      (failure) => emit(CategoriesError(failure)),
      (categories) => emit(CategoriesLoaded(categories)),
    );
  }
}
