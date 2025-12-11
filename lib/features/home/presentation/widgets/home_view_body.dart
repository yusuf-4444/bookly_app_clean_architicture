import 'package:bookly_app/features/home/logic/featured%20books%20cubit/featured_books_cubit.dart';
import 'package:bookly_app/features/home/logic/featured%20books%20cubit/featured_books_state.dart';
import 'package:bookly_app/features/home/presentation/widgets/best_seller.dart';
import 'package:bookly_app/features/home/presentation/widgets/custom_app_bar.dart';
import 'package:bookly_app/features/home/presentation/widgets/featured_list_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            children: [CustomAppBar(), FeaturedListViewBlocBuilder(), Gap(50)],
          ),
        ),
        SliverFillRemaining(child: BestSeller()),
      ],
    );
  }
}

class FeaturedListViewBlocBuilder extends StatelessWidget {
  const FeaturedListViewBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeaturedBooksCubit, FeaturedBooksState>(
      builder: (context, state) {
        if (state is Loading) {
          return const CupertinoActivityIndicator();
        } else if (state is Failure) {
          return Text(state.error);
        } else {
          return const FeaturedListView();
        }
      },
    );
  }
}
