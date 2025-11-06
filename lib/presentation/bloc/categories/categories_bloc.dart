import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/products/usecases/products_usecases.dart';
import '../../../core/exceptions/app_exceptions.dart';
import 'categories_state.dart';
import 'categories_event.dart';

class CategoriesBloc extends Bloc<CategoriesEvent, CategoriesState> {
  final ProductUsecases _productUsecases;
  
  CategoriesBloc() 
    : _productUsecases = ProductUsecases(), 
      super(const CategoriesInitial()) {
    on<CategoriesLoadRequested>(_onLoadRequested);
  }

  Future<void> _onLoadRequested(
    CategoriesLoadRequested event,
    Emitter<CategoriesState> emit,
  ) async {
    emit(const CategoriesLoading());
    
    try {
      final categories = await _productUsecases.getCategories();
      emit(CategoriesLoaded(categories));
    } catch (e) {
      // Usar el método mapException para manejar errores de manera consistente
      final exception = AppException.mapException(e, context: 'Carga de categorías');
      emit(CategoriesError(exception));
    }
  }
}
