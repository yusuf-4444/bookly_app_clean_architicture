import 'package:bookly_app/core/network/api_result.dart';
import 'package:bookly_app/features/home/data/repos/home_repo.dart';
import 'package:bookly_app/features/home/logic/featured%20books%20cubit/featured_books_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FeaturedBooksCubit extends Cubit<FeaturedBooksState> {
  final HomeRepo homeRepo;
  FeaturedBooksCubit(this.homeRepo) : super(const FeaturedBooksState.initial());

  Future<void> getFeaturedBooks() async {
    emit(const FeaturedBooksState.loading());

    try {
      final response = await homeRepo.getFeaturedBooks();
      response.when(
        success: (success) => emit(FeaturedBooksState.success(success)),
        failure: (failure) => emit(FeaturedBooksState.failure(failure)),
      );
    } catch (e) {
      emit(FeaturedBooksState.failure(e.toString()));
    }
  }
}
