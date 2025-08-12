import 'package:flutter/material.dart';

class MainDrawer extends StatelessWidget {
  final Function(String) onPressed;

  const MainDrawer({required this.onPressed, super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
            ),
            padding: EdgeInsets.all(20),
            child: Row(
              spacing: 10,
              children: [
                Icon(
                  Icons.fastfood,
                  size: 45,
                  color: Theme.of(context).colorScheme.primary,
                ),
                Text(
                  'Cooking Up!',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            title: Text(
              'Categories',
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            leading: Icon(
              Icons.set_meal,
              size: 25,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            onTap: () {
              onPressed("categories");
            },
          ),
          ListTile(
            title: Text(
              'Favorites',
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            leading: Icon(
              Icons.star,
              size: 25,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            onTap: () {
              onPressed("favorites");
            },
          ),
          ListTile(
            title: Text(
              'Filters',
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            leading: Icon(
              Icons.settings,
              size: 25,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            onTap: () {
              onPressed("filters");
            },
          ),
        ],
      ),
    );
  }
}
