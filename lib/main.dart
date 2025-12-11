import 'package:bookly_app/constants.dart';
import 'package:bookly_app/core/di/dependancy_injection.dart';
import 'package:bookly_app/core/utils/app_router.dart';
import 'package:bookly_app/core/utils/simple_bloc_observer.dart';
import 'package:bookly_app/features/home/data/models/book_model.dart';
import 'package:bookly_app/features/home/logic/featured%20books%20cubit/featured_books_cubit.dart';
import 'package:bookly_app/features/home/logic/newest%20books%20cubit%20/newest_books_cubit.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

void main() async {
  await Hive.initFlutter();
  Hive.registerAdapter(BookModelAdapter());
  await Hive.openBox<BookModel>(kFeaturedBox);
  await Hive.openBox<BookModel>(kNewestBox);
  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => const BooklyApp(), // Wrap your app
    ),
  );

  await setUpGetIT();

  Bloc.observer = SimpleBlocObserver();
}

class BooklyApp extends StatelessWidget {
  const BooklyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt.get<FeaturedBooksCubit>()),
        BlocProvider(create: (context) => getIt.get<NewestBooksCubit>()),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        useInheritedMediaQuery: true,
        locale: DevicePreview.locale(context),
        builder: DevicePreview.appBuilder,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: kPrimaryColor,
          textTheme: GoogleFonts.montserratTextTheme(
            ThemeData.dark().textTheme,
          ),
        ),
        darkTheme: ThemeData.dark(),
        routerConfig: AppRouter.router,
      ),
    );
  }
}
