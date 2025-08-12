import 'package:flutter/material.dart';
import 'package:meals_app/models/meal.dart';
import 'package:meals_app/screens/categories_screen.dart';
import 'package:meals_app/screens/filters_screen.dart';
import 'package:meals_app/screens/meals_screen.dart';
import 'package:meals_app/widgets/main_drawer.dart';

Map<Filter, bool> initialFilters = {
  Filter.glutenFree: false,
  Filter.lactoseFree: false,
  Filter.vegetarian: false,
  Filter.vegan: false,
};

Map<Filter, bool> selectedFilters = initialFilters;

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key});

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {
  int selectedIndex = 0;
  String selectedTitle = "Categories";
  List<Meal> favoriteMeals = [];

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

  toggleFavorite(Meal meal) {
    String snackBarTitle = '';

    setState(() {
      if (favoriteMeals.contains(meal)) {
        favoriteMeals.remove(meal);

        snackBarTitle = "Meal is no longer a favorite";
      } else {
        favoriteMeals.add(meal);

        snackBarTitle = "Meal marked as favorite";
      }
    });

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(snackBarTitle)));
  }

  onDrawerItemPressed(String identifier) async {
    // close drawer
    Navigator.of(context).pop();

    if (identifier == "filters") {
      dynamic result = await Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (ctx) => FiltersScreen()));

      if (result is Map<Filter, bool>) {
        selectedFilters = result;
      }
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
          ? CategoriesScreen(toggleFavorite: toggleFavorite)
          : MealsScreen(meals: favoriteMeals, toggleFavorite: toggleFavorite),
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
