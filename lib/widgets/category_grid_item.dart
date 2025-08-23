import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_app/models/category.dart';
import 'package:meals_app/models/meal.dart';
import 'package:meals_app/providers/filter_provider.dart';
import 'package:meals_app/providers/meals_provider.dart';
import 'package:meals_app/screens/filters_screen.dart';
import 'package:meals_app/screens/meals_screen.dart';
import 'package:meals_app/screens/tabs_screen.dart';

class CategoryGridItem extends ConsumerWidget {
  final Category category;

  const CategoryGridItem({required this.category, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return InkWell(
      onTap: () {
        List<Meal> filteredMeals = ref.read(mealsProvider).where((meal) {
          bool contain = meal.categories.contains(category.id);

          if (contain) {
            Map<Filter,bool> selectedFilters = ref.read(filterProvider);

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
            builder: (ctx) =>
                MealsScreen(title: category.title, meals: filteredMeals),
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
