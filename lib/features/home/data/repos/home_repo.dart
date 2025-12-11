import 'package:bookly_app/constants.dart';
import 'package:bookly_app/core/network/api_exceptions.dart';
import 'package:bookly_app/core/network/api_result.dart';
import 'package:bookly_app/core/network/api_services.dart';
import 'package:bookly_app/features/home/data/models/book_model.dart';
import 'package:dio/dio.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

class HomeRepo {
  final ApiServices apiServices;

  HomeRepo({required this.apiServices});

  Future<ApiResult<BookModel>> getFeaturedBooks() async {
    try {
      final response = await apiServices.getFeaturedBooks();
      var box = Hive.box<BookModel>(kFeaturedBox);
      box.add(response);
      return ApiResult.success(response);
    } on DioException catch (e) {
      final error = ApiExceptions.fromDioException(e);
      return ApiResult.failure(error.toString());
    } catch (e) {
      return ApiResult.failure(e.toString());
    }
  }

  Future<ApiResult<BookModel>> getNewestBooks() async {
    try {
      final response = await apiServices.getNewestBooks();
      var box = Hive.box<BookModel>(kNewestBox);
      box.add(response);
      return ApiResult.success(response);
    } on DioException catch (e) {
      final error = ApiExceptions.fromDioException(e);
      return ApiResult.failure(error.toString());
    } catch (e) {
      return ApiResult.failure(e.toString());
    }
  }
}
