import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart';
import '../../../domain/products/entities/product_entity.dart';

class ProductMapper {
  static ProductEntity fromModel(ProductModel model) => ProductEntity(
        id: model.id,
        title: model.title,
        price: model.price,
        description: model.description,
        category: model.category,
        imageUrl: model.imageUrl,
        rating: model.rating.rate,
        ratingCount: model.rating.count,
      );
}
