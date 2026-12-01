import 'package:flutter/material.dart';
import 'package:home_screen/models/meal.dart';
import 'package:home_screen/widgets/meal_item_trait.dart';
import 'package:transparent_image/transparent_image.dart';

class MealItem extends StatelessWidget{
  const MealItem({
    super.key,
    required this.meal,
    required this.onSelectMeal,
  });
  
  final Meal meal;
  final void Function(Meal meal) onSelectMeal;

  String get complexityText {
    return meal.complexity.name[0].toUpperCase() + meal.complexity.name.substring(1);
  }

  String get affordabilityText {
    return meal.affordability.name[0].toUpperCase() + meal.affordability.name.substring(1);
  }
  
  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: () {
          onSelectMeal(meal);
        },
        child: Stack(
          children: [
            FadeInImage(
                placeholder: MemoryImage(kTransparentImage),
                image: NetworkImage(meal.imageUrl),
            ), //
            Positioned(
              bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  color: Colors.black45,
                  padding: EdgeInsets.symmetric(vertical: 6, horizontal: 40),
                  child: Column(
                    children: [
                      Text(
                        meal.title,
                        maxLines: 2,
                        textAlign: TextAlign.center,
                        softWrap: true,
                        overflow: TextOverflow.ellipsis, //very long text ...
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white
                        ),
                      ),
                      SizedBox(height: 12,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          MealItemTrait(
                            icon: Icons.schedule,
                            label: '${meal.duration} min',
                          ), //
                          SizedBox(width: 12,),
                           MealItemTrait(
                               icon: Icons.work,
                               label: complexityText,
                           ),
                          SizedBox(width: 12,),
                           MealItemTrait(
                               icon: Icons.account_balance,
                               label: affordabilityText ,
                           ),
                        ],
                      ),
                    ],
                  ),
                )
             )
          ],
        ),
      ),
    );
  }
}