import 'package:flutter/material.dart';
import 'package:fruits_app/features/on_boarding/presentation/views/widgets/page_view_item.dart';
import 'package:fruits_app/generated/assets.dart';
import 'package:fruits_app/generated/l10n.dart';
import 'package:fruits_app/core/utils/widgets/app_logo.dart';
import 'package:fruits_app/core/utils/text_styles.dart';

class OnBoardingPageView extends StatelessWidget {
  const OnBoardingPageView({super.key, required this.pageController});
  final PageController pageController;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: PageView(
        controller: pageController,
        children: [
          PageViewItem(
            isVisible: true,
            image: Assets.imagesFruitbasket,
            bgImage: Assets.imagesFirstPageBG,
            subtitle: S.of(context).onBoardingDescription1,
            title: Column(
              children: [
                Text(
                  S.of(context).welcomeTo,
                  style: TextStyles.textStyle23Bold,
                ),
                SizedBox(height: 10),
                AppLogo(height: 48),
              ],
            ),
          ),
          PageViewItem(
            isVisible: false,
            image: Assets.imagesPineapple,
            bgImage: Assets.imagesFirstPageBG,
            subtitle: S.of(context).onBoardingDescription2,
            title: Text(
              S.of(context).searchAndShop,
              style: TextStyles.textStyle23Bold,
            ),
          ),
        ],
      ),
    );
  }
}
