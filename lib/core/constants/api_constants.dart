class ApiConstants {
  static const String baseUrl = 'https://dummyjson.com';
  static const String recipesEndpoint = '$baseUrl/recipes';
  
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}
