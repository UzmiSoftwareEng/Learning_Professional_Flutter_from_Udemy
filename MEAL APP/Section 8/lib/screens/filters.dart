import 'package:flutter/material.dart';

class FiltersScreen extends StatefulWidget{
  const FiltersScreen({super.key});

  @override
  State<FiltersScreen> createState() {
     return _FiltersScreenState();
  }
}

class _FiltersScreenState extends State<FiltersScreen> {
  var _glutenFreeFilterSet = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Filters'),
      ),
      body: Column(
        children: [
           SwitchListTile(
               value: _glutenFreeFilterSet,
               onChanged: (isCorrect) {
                 setState(() {
                   _glutenFreeFilterSet = isCorrect;
                 });
               },
               title: Text(
                 'Gluten-free',
                 style:  Theme.of(context).textTheme.titleLarge!.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                 ),
               ),
             subtitle: Text(
               'Only include gluten-free meal',
               style:  Theme.of(context).textTheme.titleMedium!.copyWith(
               color: Theme.of(context).colorScheme.onSurface,
               ),
             ),
             activeColor: Theme.of(context).colorScheme.tertiary,
             contentPadding: EdgeInsets.only(left: 30, right: 20),
           ),
        ],
      ),
    );
  }

}