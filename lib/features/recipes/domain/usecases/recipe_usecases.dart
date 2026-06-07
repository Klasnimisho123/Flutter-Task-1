import '../../data/models/recipe_model.dart';
import '../../data/repositories/recipe_repository.dart';

class GetRecipesUseCase {
  final RecipeRepository repository;

  GetRecipesUseCase({required this.repository});

  Future<RecipesResponseModel> call({int skip = 0, int limit = 30}) {
    return repository.getRecipes(skip: skip, limit: limit);
  }
}

class GetRecipeDetailUseCase {
  final RecipeRepository repository;

  GetRecipeDetailUseCase({required this.repository});

  Future<RecipeModel> call(int id) {
    return repository.getRecipeDetail(id);
  }
}
