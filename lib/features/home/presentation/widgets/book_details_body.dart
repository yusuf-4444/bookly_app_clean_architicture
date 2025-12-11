import 'package:bookly_app/core/utils/styles.dart';
import 'package:bookly_app/features/home/presentation/widgets/book_action.dart';
import 'package:bookly_app/features/home/presentation/widgets/book_details_app_bar.dart';
import 'package:bookly_app/features/home/presentation/widgets/book_rating.dart';
import 'package:bookly_app/features/home/presentation/widgets/custom_book_image.dart';
import 'package:bookly_app/features/home/presentation/widgets/similar_books.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class BookDetailsBody extends StatelessWidget {
  const BookDetailsBody({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const BookDetailsAppBar(),
                const Gap(25),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * .28),
                  child: const CustomBookImage(),
                ),
                const Gap(43),
                const Text("The Jungle Book", style: Styles.textStyle30),
                const Gap(6),
                Opacity(
                  opacity: .5,
                  child: Text(
                    "Rudyard Kipling",
                    style: Styles.textStyle16.copyWith(
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
                const Gap(18),
                const BookRating(),
                const Gap(37),

                const BookAction(),

                const Gap(37),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 22.0),
                    child: Text(
                      "You can also like",
                      style: Styles.textStyle16.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                const Gap(16),

                const SimilarBooks(),
                const Gap(20),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
