import 'package:flutter/material.dart';
import 'package:meals_app/data/dummy_data.dart';
import 'package:meals_app/models/category.dart';
import 'package:meals_app/models/meal.dart';
import 'package:meals_app/screens/filters_screen.dart';
import 'package:meals_app/screens/meals_screen.dart';
import 'package:meals_app/screens/tabs_screen.dart';

class CategoryGridItem extends StatelessWidget {
  final Category category;
  final Function(Meal) toggleFavorite;

  const CategoryGridItem({
    required this.category,
    required this.toggleFavorite,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        List<Meal> filteredMeals = dummyMeals.where((meal) {
          bool contain = meal.categories.contains(category.id);

          if (contain) {
            // apply filters
            if (selectedFilters[Filter.glutenFree]! && meal.isGlutenFree) {
              return true;
            }

            if (selectedFilters[Filter.lactoseFree]! && meal.isLactoseFree) {
              return true;
            }

            if (selectedFilters[Filter.vegetarian]! && meal.isVegetarian) {
              return true;
            }

            if (selectedFilters[Filter.vegan]! && meal.isVegan) {
              return true;
            }
          }

          return false;
        }).toList();

        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (ctx) => MealsScreen(
              title: category.title,
              meals: filteredMeals,
              toggleFavorite: toggleFavorite,
            ),
          ),
        );
      },
      borderRadius: BorderRadius.circular(15),
      splashColor: Theme.of(context).colorScheme.onPrimaryContainer,
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(
            colors: [
              category.color.withValues(alpha: 0.5),
              category.color.withValues(alpha: 0.9),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Text(
          category.title,
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}
