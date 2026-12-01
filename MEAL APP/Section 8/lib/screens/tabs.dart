import 'package:flutter/material.dart';
import 'package:home_screen/screens/categories.dart';
import 'package:home_screen/screens/meals.dart';

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key});

  @override
  State<TabsScreen> createState() {
    return _TabsScreenState();
    }
  }
 class _TabsScreenState extends State<TabsScreen> {
     int _selectPageIndex = 0;

     void _selectPage(int index) {
       setState(() {
         _selectPageIndex = index;
       });
     }

  @override
  Widget build(BuildContext context) {
       Widget activeScreen = const CategoriesScreen();
       var activeScreenTitle = 'Categories';

       if (_selectPageIndex == 1){
         activeScreen = MealsScreen(title: 'Favourites', meals: []);
         //activeScreenTitle = 'Your Favourite';
       }
    return Scaffold(
      appBar: AppBar(
        title: Text(activeScreenTitle),
      ),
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