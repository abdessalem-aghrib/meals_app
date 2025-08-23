import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_app/providers/favorites_provider.dart';
import 'package:meals_app/screens/categories_screen.dart';
import 'package:meals_app/screens/filters_screen.dart';
import 'package:meals_app/screens/meals_screen.dart';
import 'package:meals_app/widgets/main_drawer.dart';

class TabsScreen extends ConsumerStatefulWidget {
  const TabsScreen({super.key});

  @override
  ConsumerState<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends ConsumerState<TabsScreen> {
  int selectedIndex = 0;
  String selectedTitle = "Categories";

  selectTab(int index) {
    setState(() {
      selectedIndex = index;

      if (index == 0) {
        selectedTitle = "Categories";
      } else {
        selectedTitle = "Favorites";
      }
    });
  }

  onDrawerItemPressed(String identifier) async {
    // close drawer
    Navigator.of(context).pop();

    if (identifier == "filters") {
      Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (ctx) => FiltersScreen()));
    } else if (identifier == "categories") {
      selectTab(0);
    } else if (identifier == "favorites") {
      selectTab(1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(selectedTitle)),
      drawer: MainDrawer(onPressed: onDrawerItemPressed),
      body: selectedIndex == 0
          ? CategoriesScreen()
          : MealsScreen(meals: ref.watch(favoritesProvider)),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: selectTab,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.set_meal),
            label: 'Categories',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Favorites'),
        ],
      ),
    );
  }
}
