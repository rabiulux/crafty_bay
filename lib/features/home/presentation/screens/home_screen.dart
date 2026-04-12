import 'package:crafty_bay/features/shared/presentation/providers/main_nav_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../../../app/asset_paths.dart';
import '../../../shared/presentation/widgets/product_card.dart';
import '../widgets/app_bar_icon_button.dart';
import '../widgets/home_category_list.dart';
import '../widgets/home_slider.dart';
import '../widgets/horizontal_product_list_view.dart';
import '../widgets/product_search_bar.dart';
import '../widgets/section_header.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              const SizedBox(height: 8),
              ProductSearchBar(),
              const SizedBox(height: 8),
              HomeSlider(),
              const SizedBox(height: 8),
              SectionHeader(title: 'All Categories', onTapSeaAll: () {
                context.read<MainNavProvider>().moveToCategory();
              }),
              const SizedBox(height: 8),

              _buildCategoryList(),

              const SizedBox(height: 8),
              SectionHeader(title: 'Popular', onTapSeaAll: () {}),
              const SizedBox(height: 8),
              HorizontalProductListView(),

              SectionHeader(title: 'Special', onTapSeaAll: () {}),
              HorizontalProductListView(),
              const SizedBox(height: 8),

              SectionHeader(title: 'New', onTapSeaAll: () {}),
              HorizontalProductListView(),
              const SizedBox(height: 8),

              HorizontalProductListView(),
              // ProductCard(productModel: null,),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryList() {
    return HomeCategoryList();
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      title: SvgPicture.asset(AssetPaths.navLogoSvg),
      actions: [
        AppBarIconButton(onTap: () {}, icon: Icons.person),
        SizedBox(width: 8),
        AppBarIconButton(onTap: () {}, icon: Icons.call),
        SizedBox(width: 8),
        AppBarIconButton(
          onTap: () {},
          icon: Icons.notifications_active_outlined,
        ),
        SizedBox(width: 8),
      ],
    );
  }
}


