import '../entities/category_entity.dart';
import '../repositories/category_repository.dart';

class GetCategoryListUseCase {
  final CategoryRepository repository;
  GetCategoryListUseCase({required this.repository});

  Future<List<CategoryEntity>> execute() => repository.getCategories();
}
