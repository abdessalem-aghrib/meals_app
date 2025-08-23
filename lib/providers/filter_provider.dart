import 'package:flutter_riverpod/flutter_riverpod.dart';

enum Filter { glutenFree, lactoseFree, vegetarian, vegan }

var filterProvider = StateNotifierProvider((ref) => FilterProviderNotifier());

class FilterProviderNotifier extends StateNotifier<Map<Filter, bool>> {
  FilterProviderNotifier()
    : super({
        Filter.glutenFree: true,
        Filter.lactoseFree: true,
        Filter.vegetarian: false,
        Filter.vegan: true,
      });

  setFilter(Filter filter, bool value) {
    // state[filter] = value; // not working

    state = Map.of(state..[filter] = value);

    // state = {...state, filter: value};
  }
}
