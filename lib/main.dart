import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recipe_app/core/theme/app_theme.dart';
import 'package:recipe_app/features/recipes/presentation/pages/recipes_list_page.dart';
import 'package:recipe_app/features/recipes/presentation/pages/recipe_detail_page.dart';

void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipe App',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: const RecipesListPage(),
      routes: {
        '/recipes': (context) => const RecipesListPage(),
        '/recipe-detail': (context) {
          final recipeId = ModalRoute.of(context)?.settings.arguments as int;
          return RecipeDetailPage(recipeId: recipeId);
        },
      },
    );
  }
}
