import 'package:flutter/material.dart';
import 'package:home_screen/models/meal.dart';
import 'package:home_screen/screens/meal_details.dart';
import 'package:home_screen/widgets/meal_item.dart';

class MealsScreen extends StatelessWidget {
  const MealsScreen({
    super.key,
    this.title,
    required this.meals,
    required this.onToggleFavorite
  });

  final String? title;
  final List<Meal> meals;
  final void Function(Meal meal) onToggleFavorite;

  void selectMeal(BuildContext context, Meal meal) {
    Navigator.push(
        context,
        MaterialPageRoute(builder: (ctx) => MealDetailsScreen(
            meal: meal,
            onToggleFavorite: onToggleFavorite,
          ),
        ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget content = Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Uh oh....No meal found!!',
              style: Theme.of(context).textTheme.headlineLarge!.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
              ),
            ) , //
            SizedBox(height: 15,),
            Text(
              'Select something new and tasty',
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ],
        ),
      );
      if (meals.isNotEmpty) {
        content = ListView.builder(
          itemCount: meals.length,
          itemBuilder: (ctx, index) => MealItem(
            meal: meals[index],
            onSelectMeal: (meal) {
            selectMeal(context, meal);
            },
          ),
        );
    }
      if (title == null) {
        return content;
      }
      return  Scaffold(
        appBar: AppBar(
          title: Text(title!),
        ),
        body: content,
      );
  }

}