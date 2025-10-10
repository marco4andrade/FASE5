import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/products/usecases/products_usecases.dart';
import '../../../core/exceptions/app_exceptions.dart';
import 'categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  final GetCategories getCategories;
  CategoriesCubit({required this.getCategories}) : super(const CategoriesInitial());

  Future<void> load() async {
    emit(const CategoriesLoading());
    
    try {
      final categories = await getCategories();
      emit(CategoriesLoaded(categories));
    } catch (e) {
      final exception = e is AppException ? e : UnknownException(
        message: 'Error inesperado al cargar categorías: ${e.toString()}',
        originalError: e,
      );
      emit(CategoriesError(exception));
    }
  }
}
