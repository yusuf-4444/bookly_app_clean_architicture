import 'package:freezed_annotation/freezed_annotation.dart';

part 'newest_books_cubit_state.freezed.dart';

@freezed
class NewestBooksCubitState<T> with _$NewestBooksCubitState {
  const factory NewestBooksCubitState.initial() = _Initial;
  const factory NewestBooksCubitState.loading() = Loading;
  const factory NewestBooksCubitState.success(T data) = Success<T>;
  const factory NewestBooksCubitState.failure(String error) = Failure;
}
