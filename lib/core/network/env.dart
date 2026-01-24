import 'package:flutter_dotenv/flutter_dotenv.dart';

class Env {
  static String get tmdbApiKey => dotenv.env['TMDB_API_KEY'] ?? '';
  static String get baseUrl => dotenv.env['BASE_URL'] ?? '';
  static String get imageUrl => dotenv.env['IMAGE_BASE_URL'] ?? '';
}