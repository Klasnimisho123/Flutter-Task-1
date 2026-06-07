import '../datasources/recipe_remote_datasource.dart';
import '../models/recipe_model.dart';

class RecipeRepository {
  final RecipeRemoteDataSource remoteDataSource;

  RecipeRepository({required this.remoteDataSource});

  Future<RecipesResponseModel> getRecipes({int skip = 0, int limit = 30}) async {
    return await remoteDataSource.getRecipes(skip: skip, limit: limit);
  }

  Future<RecipeModel> getRecipeDetail(int id) async {
    return await remoteDataSource.getRecipeDetail(id);
  }
}
