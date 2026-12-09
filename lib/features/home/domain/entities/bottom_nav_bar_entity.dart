import '../../../../generated/assets.dart';
import '../../../../generated/l10n.dart';

class BottomNavBarEntity {
  final int index;
  final String title;
  final String activeIcon;
  final String inActiveIcon;

  BottomNavBarEntity({
    required this.index,
    required this.title,
    required this.activeIcon,
    required this.inActiveIcon,
  });
}

List<BottomNavBarEntity> get bottomNavBarList => [
      BottomNavBarEntity(
        index: 0,
        title: S.current.home,
        activeIcon: Assets.boldHomeBold,
        inActiveIcon: Assets.outlinedHomeOutlined,
      ),
      BottomNavBarEntity(
        index: 1,
        title: S.current.products,
        activeIcon: Assets.boldCategoriesBold,
        inActiveIcon: Assets.outlinedCategoriesOutlined,
      ),
      BottomNavBarEntity(
        index: 2,
        title: S.current.shoppingCart,
        activeIcon: Assets.boldShoppingCartBold,
        inActiveIcon: Assets.outlinedShoppingCartOutlined,
      ),
      BottomNavBarEntity(
        index: 3,
        title: S.current.myAccount,
        activeIcon: Assets.boldUserBold,
        inActiveIcon: Assets.outlinedUserOutlined,
      ),
    ];
