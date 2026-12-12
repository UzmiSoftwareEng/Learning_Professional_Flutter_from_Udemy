import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:home_screen/data/dummy_data.dart';
import 'package:home_screen/models/meal.dart';
import 'package:home_screen/screens/categories.dart';
import 'package:home_screen/screens/filters.dart';
import 'package:home_screen/screens/meals.dart';
import 'package:home_screen/widgets/drawer_widget.dart';
import 'package:home_screen/Providers/meals_provider.dart';


const kInitialFilters = {
  Filter.glutenFree: false,
  Filter.lactoseFree: false,
  Filter.vegetarian: false,
  Filter.vegan: false,
};

class TabsScreen extends ConsumerStatefulWidget {
  const TabsScreen({super.key});

  @override
  ConsumerState<TabsScreen> createState() {
    return _TabsScreenState();
    }
  }
 class _TabsScreenState extends ConsumerState<TabsScreen> {
     int _selectPageIndex = 0;
     final List<Meal> _favoriteMeals = [];
     Map<Filter , bool> _selectedFilters = kInitialFilters;

     void _showMessage(String message) {
       ScaffoldMessenger.of(context).clearSnackBars();
       ScaffoldMessenger.of(context).showSnackBar(
           SnackBar(
             duration: Duration(seconds: 3),
             content: Text(message),
             ),
           );
         }

     void _toggleMealFavoriteStatus(Meal meal) {
       final isExisting = _favoriteMeals.contains(meal);

       if (isExisting) {
         setState(() {
           _favoriteMeals.remove(meal);
         });
         _showMessage('Meal is no longer a favorite');
       }else {
         setState(() {
           _favoriteMeals.add(meal);
         });
         _showMessage('Marked as favorite');
       }
     }

     void _selectPage(int index) {
       setState(() {
         _selectPageIndex = index;
       });
     }

     void _setScreen(String identifier) async {
       Navigator.of(context).pop();
       if (identifier == 'Settings') {
       final result = await Navigator.of(context).push<Map<Filter, bool>>(
           MaterialPageRoute(
             builder: (ctx) => FiltersScreen(currentFilters: _selectedFilters,),
           ),
         );

          setState(() {
            _selectedFilters = result ?? kInitialFilters;
          });
       }
     }

  @override
  Widget build(BuildContext context) {
       final meals = ref.watch(mealsProvider);
       final availableMeals = meals.where((meal) {
          if (_selectedFilters[Filter.glutenFree]! && meal.isGlutenFree) {
            return false;
          }
          if (_selectedFilters[Filter.lactoseFree]! && meal.isLactoseFree) {
            return false;
          }
          if (_selectedFilters[Filter.vegetarian]! && meal.isVegetarian) {
            return false;
          }
          if (_selectedFilters[Filter.vegan]! && meal.isVegan) {
            return false;
          }
          return true;
       }).toList();

       Widget activeScreen = CategoriesScreen(
         onToggleFavorite: _toggleMealFavoriteStatus,
         availableMeals: availableMeals,
       );
       var activeScreenTitle = 'Categories';

       if (_selectPageIndex == 1){
         activeScreen = MealsScreen(
           meals: _favoriteMeals,
           onToggleFavorite: _toggleMealFavoriteStatus,
         );
           activeScreenTitle = 'Your Favourite';
       }
    return Scaffold(
      appBar: AppBar(
        title: Text(activeScreenTitle),
      ),
      drawer: DrawerWidget(onSelectScreen: _setScreen,),
      body: activeScreen,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectPageIndex,
        onTap: _selectPage,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.set_meal_outlined), label: 'Categories' ),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Favourites' ),
        ],
      ),
    );
  }
 }