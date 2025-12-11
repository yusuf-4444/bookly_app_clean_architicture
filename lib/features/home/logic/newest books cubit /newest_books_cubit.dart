import 'package:bookly_app/core/network/api_result.dart';
import 'package:bookly_app/features/home/data/repos/home_repo.dart';
import 'package:bookly_app/features/home/logic/newest%20books%20cubit%20/newest_books_cubit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NewestBooksCubit extends Cubit<NewestBooksCubitState> {
  final HomeRepo homeRepo;
  NewestBooksCubit(this.homeRepo)
    : super(const NewestBooksCubitState.initial());

  Future<void> getNewestBooks() async {
    emit(const NewestBooksCubitState.loading());

    try {
      final response = await homeRepo.getNewestBooks();
      response.when(
        success: (success) => emit(NewestBooksCubitState.success(success)),
        failure: (failure) => emit(NewestBooksCubitState.failure(failure)),
      );
    } catch (e) {
      emit(NewestBooksCubitState.failure(e.toString()));
    }
  }
}
