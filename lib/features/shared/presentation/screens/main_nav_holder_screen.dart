import 'package:crafty_bay/features/cart/presentation/screens/cart_screen.dart';
import 'package:crafty_bay/features/shared/presentation/providers/main_nav_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../category/presentation/screens/category_screen.dart' show CategoryScreen;
import '../../../home/presentation/screens/home_screen.dart';
import '../../../wishlist/presentation/screens/wish_list_screen.dart';

class MainNavHolderScreen extends StatefulWidget {
  const MainNavHolderScreen({super.key});

  static const String name = '/main-nav';

  @override
  State<MainNavHolderScreen> createState() => _MainNavHolderScreenState();
}

class _MainNavHolderScreenState extends State<MainNavHolderScreen> {

  final List<Widget> _screens = [
    HomeScreen(),
    CategoryScreen(),
    CartScreen(),
    WishListScreen(),
  ];

  // late final MainNavProvider _mainNavProvider;
  // @override
  // void initState() {
  //   // TODO: implement initState
  //   super.initState();
  //   _mainNavProvider = context.read<MainNavProvider>();
  // }

  @override
  Widget build(BuildContext context) {
    return Consumer<MainNavProvider>(
      builder: (context, mainNavProvider, _ ) {
        return Scaffold(
          body: _screens[mainNavProvider.selectedIndex],
          bottomNavigationBar: NavigationBar(onDestinationSelected: mainNavProvider.changeIndex,
            selectedIndex: mainNavProvider.selectedIndex,
            elevation: 3,
            destinations: [
              NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
              NavigationDestination(icon: Icon(Icons.dashboard), label: 'Categories'),
              NavigationDestination(icon: Icon(Icons.shopping_cart), label: 'Cart'),
              NavigationDestination(icon: Icon(Icons.favorite_outline), label: 'Wish'),
            ],

          ),
        );
      }
    );
  }
}
