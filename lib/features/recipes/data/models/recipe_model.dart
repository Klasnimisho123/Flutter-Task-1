import 'package:json_annotation/json_annotation.dart';

part 'recipe_model.g.dart';

@JsonSerializable()
class RecipeModel {
  final int id;
  final String name;
  final List<String> ingredients;
  final List<String> instructions;
  final int prepTimeMinutes;
  final int cookTimeMinutes;
  final int servings;
  final String difficulty;
  final String cuisine;
  final int caloriesPerServing;
  final List<String> tags;
  final String image;
  final double rating;
  final int reviewCount;
  final List<String> mealType;

  RecipeModel({
    required this.id,
    required this.name,
    required this.ingredients,
    required this.instructions,
    required this.prepTimeMinutes,
    required this.cookTimeMinutes,
    required this.servings,
    required this.difficulty,
    required this.cuisine,
    required this.caloriesPerServing,
    required this.tags,
    required this.image,
    required this.rating,
    required this.reviewCount,
    required this.mealType,
  });

  factory RecipeModel.fromJson(Map<String, dynamic> json) =>
      _$RecipeModelFromJson(json);

  Map<String, dynamic> toJson() => _$RecipeModelToJson(this);

  // For UI display
  String get totalTime => '${prepTimeMinutes + cookTimeMinutes} min';
  String get displayDifficulty => difficulty;
  String get displayRating => rating.toString();
}

@JsonSerializable()
class RecipesResponseModel {
  final List<RecipeModel> recipes;
  final int total;
  final int skip;
  final int limit;

  RecipesResponseModel({
    required this.recipes,
    required this.total,
    required this.skip,
    required this.limit,
  });

  factory RecipesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RecipesResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$RecipesResponseModelToJson(this);
}
