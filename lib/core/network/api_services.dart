import 'package:bookly_app/core/network/api_constants.dart';
import 'package:bookly_app/features/home/data/models/book_model.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'api_services.g.dart';

@RestApi(baseUrl: ApiConstants.baseUrl)
abstract class ApiServices {
  factory ApiServices(Dio dio) = _ApiServices;

  @GET(ApiConstants.featuredBooks)
  Future<BookModel> getFeaturedBooks();

  @GET(ApiConstants.newestBooks)
  Future<BookModel> getNewestBooks();
}
