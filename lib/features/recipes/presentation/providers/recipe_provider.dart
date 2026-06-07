import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recipe_app/core/constants/api_constants.dart';
import 'package:recipe_app/features/recipes/data/datasources/recipe_remote_datasource.dart';
import 'package:recipe_app/features/recipes/data/models/recipe_model.dart';
import 'package:recipe_app/features/recipes/data/repositories/recipe_repository.dart';
import 'package:recipe_app/features/recipes/domain/usecases/recipe_usecases.dart';

// Dio Provider
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: ApiConstants.connectTimeout,
      receiveTimeout: ApiConstants.receiveTimeout,
    ),
  );
  return dio;
});

// DataSource Provider
final recipeRemoteDataSourceProvider = Provider<RecipeRemoteDataSource>((ref) {
  final dio = ref.watch(dioProvider);
  return RecipeRemoteDataSource(dio: dio);
});

// Repository Provider
final recipeRepositoryProvider = Provider<RecipeRepository>((ref) {
  final dataSource = ref.watch(recipeRemoteDataSourceProvider);
  return RecipeRepository(remoteDataSource: dataSource);
});

// UseCases Providers
final getRecipesUseCaseProvider = Provider<GetRecipesUseCase>((ref) {
  final repository = ref.watch(recipeRepositoryProvider);
  return GetRecipesUseCase(repository: repository);
});

final getRecipeDetailUseCaseProvider = Provider<GetRecipeDetailUseCase>((ref) {
  final repository = ref.watch(recipeRepositoryProvider);
  return GetRecipeDetailUseCase(repository: repository);
});

// Recipes List State Provider
final recipesListProvider = FutureProvider<RecipesResponseModel>((ref) async {
  final useCase = ref.watch(getRecipesUseCaseProvider);
  return useCase.call();
});

// Recipe Detail State Provider
final recipeDetailProvider = FutureProvider.family<RecipeModel, int>((ref, id) async {
  final useCase = ref.watch(getRecipeDetailUseCaseProvider);
  return useCase.call(id);
});
