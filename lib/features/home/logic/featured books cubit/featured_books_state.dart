import 'package:freezed_annotation/freezed_annotation.dart';

part 'featured_books_state.freezed.dart';

@freezed
class FeaturedBooksState<T> with _$FeaturedBooksState {
  const factory FeaturedBooksState.initial() = _Initial;
  const factory FeaturedBooksState.loading() = Loading;
  const factory FeaturedBooksState.success(T data) = Success<T>;
  const factory FeaturedBooksState.failure(String error) = Failure;
}
