import 'package:dio/dio.dart';
import 'package:recipe_app/core/constants/api_constants.dart';
import '../models/recipe_model.dart';

class RecipeRemoteDataSource {
  final Dio dio;

  RecipeRemoteDataSource({required this.dio});

  Future<RecipesResponseModel> getRecipes({int skip = 0, int limit = 30}) async {
    try {
      final response = await dio.get(
        ApiConstants.recipesEndpoint,
        queryParameters: {
          'skip': skip,
          'limit': limit,
        },
      );

      return RecipesResponseModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch recipes: $e');
    }
  }

  Future<RecipeModel> getRecipeDetail(int id) async {
    try {
      final response = await dio.get(
        '${ApiConstants.recipesEndpoint}/$id',
      );

      return RecipeModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch recipe detail: $e');
    }
  }
}
