import 'package:basic_bibile/models/bibile_model.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'api_service.g.dart';

@RestApi(baseUrl: "https://bible-api.com/")
abstract class BibleApiService {
  factory BibleApiService(Dio dio, {String baseUrl}) = _BibleApiService;

  @GET("{reference}")
  Future<BibleResponse> getChapter(
      @Path("reference") String reference,
      );
}

// Enhanced API Service with better error handling
class EnhancedBibleApiService {
  final BibleApiService _apiService;
  final Dio _dio;

  EnhancedBibleApiService(this._dio) : _apiService = BibleApiService(_dio) {
    // Configure Dio with interceptors for better error handling
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          handler.next(options);
        },
        onResponse: (response, handler) {
          handler.next(response);
        },
        onError: (error, handler) {
          handler.next(error);
        },
      ),
    );

    // Set timeouts
    _dio.options.connectTimeout = const Duration(seconds: 10);
    _dio.options.receiveTimeout = const Duration(seconds: 10);
    _dio.options.sendTimeout = const Duration(seconds: 10);
  }

  Future<BibleResponse?> getChapter(String reference) async {
    try {
      // Clean and format the reference
      final cleanReference = _cleanReference(reference);

      final response = await _apiService.getChapter(cleanReference);

      // Validate the response
      if (response.verses.isEmpty) {
        return null;
      }

      return response;
    } on DioException catch (e) {

      switch (e.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          throw Exception('Request timeout. Please check your internet connection.');
        case DioExceptionType.badResponse:
          if (e.response?.statusCode == 404) {
            throw Exception('Bible reference not found. Please check the book name and chapter number.');
          }
          throw Exception('Server error: ${e.response?.statusCode}');
        case DioExceptionType.connectionError:
          throw Exception('Connection error. Please check your internet connection.');
        default:
          throw Exception('An unexpected error occurred: ${e.message}');
      }
    } catch (e) {
      throw Exception('Failed to fetch Bible data: $e');
    }
  }

  String _cleanReference(String reference) {
    // Remove extra spaces and format properly
    String cleaned = reference.trim();

    // Handle common formatting issues
    cleaned = cleaned.replaceAll(RegExp(r'\s+'), ' '); // Replace multiple spaces with single space

    // For API compatibility, some APIs prefer different formats
    // You might need to adjust this based on your specific API requirements
    return cleaned;
  }
}