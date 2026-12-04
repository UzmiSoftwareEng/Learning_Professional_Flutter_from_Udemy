import 'package:flutter/material.dart';

class DrawerWidget extends StatelessWidget{
  const DrawerWidget({
    super.key,
    required this.onSelectScreen,
  });

  final void Function(String identifier) onSelectScreen;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.primary,
                  Theme.of(context).colorScheme.primary.withValues(alpha: 0.4),
              ],
              begin: Alignment.topLeft,
              end:  Alignment.bottomRight,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.fastfood,
                    size: 20, color: Theme.of(context).colorScheme.onSurface,
                  ), //
                  SizedBox(width: 8,),
                  Text(
                    'Home',
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),),
                ],
              ), //
          ), //
          ListTile(
            leading: Icon(Icons.restaurant,
              size: 23,
              color: Theme.of(context).colorScheme.onSurface,
            ), //
            title: Text('Meals', style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
              fontSize: 20
            ),),
            onTap: () {
              onSelectScreen('Meals'
              );
            } ,
          ),
          ListTile(
            leading: Icon(Icons.settings,
              size: 23,
              color: Theme.of(context).colorScheme.onSurface,
            ), //
            title: Text('Setting', style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
              fontSize: 20
            ),),
            onTap: () {
              onSelectScreen('Settings');
            },
          )
        ],
      )
    );
  }

}