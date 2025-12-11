import 'package:bookly_app/core/utils/styles.dart';
import 'package:flutter/cupertino.dart';
import 'package:gap/gap.dart';

class BookRating extends StatelessWidget {
  const BookRating({
    super.key,
    this.mainAxisAlignment = MainAxisAlignment.center,
  });
  final MainAxisAlignment mainAxisAlignment;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: mainAxisAlignment,
      children: const [
        Icon(CupertinoIcons.star_fill, color: Color(0xffFFDD4F)),
        Gap(6.3),
        Text("4.8", style: Styles.textStyle16),
        Gap(5),
        Opacity(opacity: .5, child: Text("(245)", style: Styles.textStyle14)),
      ],
    );
  }
}
