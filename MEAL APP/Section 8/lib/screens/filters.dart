import 'package:flutter/material.dart';
import 'package:home_screen/screens/tabs.dart';
import 'package:home_screen/widgets/drawer_widget.dart';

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
      drawer: DrawerWidget(onSelectScreen: (identifier) {
        Navigator.of(context).pop();
        if (identifier == 'meals') {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (ctx) =>
                TabsScreen(),
            ),
          );
         }
      }),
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
             activeThumbColor: Theme.of(context).colorScheme.tertiary,
             contentPadding: EdgeInsets.only(left: 30, right: 20),
           ),
        ],
      ),
    );
  }

}