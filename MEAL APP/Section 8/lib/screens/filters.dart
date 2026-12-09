import 'package:flutter/material.dart';

enum Filter {
  glutenFree,
  lactoseFree,
  vegetarian,
  vegan,
}

class FiltersScreen extends StatefulWidget{
  const FiltersScreen({
    super.key,
    required this.currentFilters,
  });

  final Map<Filter , bool> currentFilters;

  @override
  State<FiltersScreen> createState() {
     return _FiltersScreenState();
  }
}

class _FiltersScreenState extends State<FiltersScreen> {
  var _glutenFreeFilterSet = false;
  var _lactoseFreeFilterSet = false;
  var _vegetarianFilterSet = false;
  var _veganFilterSet = false;

  @override
  void initState(){
    super.initState();
    _glutenFreeFilterSet = widget.currentFilters[Filter.glutenFree]!;
    _lactoseFreeFilterSet = widget.currentFilters[Filter.lactoseFree]!;
    _vegetarianFilterSet = widget.currentFilters[Filter.vegetarian]!;
    _veganFilterSet = widget.currentFilters[Filter.vegan]!;

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Filters'),
      ),
      // drawer: DrawerWidget(onSelectScreen: (identifier) {
      //   Navigator.of(context).pop();
      //   if (identifier == 'meals') {
      //     Navigator.of(context).push(
      //       MaterialPageRoute(builder: (ctx) =>
      //           TabsScreen(),
      //       ),
      //     );
      //    }
      // }),
      body: WillPopScope(
        onWillPop: () async {
          Navigator.of(context).pop({
            Filter.glutenFree: _glutenFreeFilterSet,
            Filter.lactoseFree: _lactoseFreeFilterSet,
            Filter.vegetarian: _vegetarianFilterSet,
            Filter.vegan: _veganFilterSet,
          });
          return false;
        },
        child: Column(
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
            SwitchListTile(
              value: _lactoseFreeFilterSet,
              onChanged: (isCorrect) {
                setState(() {
                  _lactoseFreeFilterSet = isCorrect;
                });
              },
              title: Text(
                'Lactose-free',
                style:  Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              subtitle: Text(
                'Only include lactose-free meal',
                style:  Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              activeThumbColor: Theme.of(context).colorScheme.tertiary,
              contentPadding: EdgeInsets.only(left: 30, right: 20),
            ),
            SwitchListTile(
              value: _vegetarianFilterSet,
              onChanged: (isCorrect) {
                setState(() {
                  _vegetarianFilterSet = isCorrect;
                });
              },
              title: Text(
                'Vegetarian',
                style:  Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              subtitle: Text(
                'Only include vegetarian meal',
                style:  Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              activeThumbColor: Theme.of(context).colorScheme.tertiary,
              contentPadding: EdgeInsets.only(left: 30, right: 20),
            ),
            SwitchListTile(
              value: _veganFilterSet,
              onChanged: (isCorrect) {
                setState(() {
                  _veganFilterSet = isCorrect;
                });
              },
              title: Text(
                'Vegan',
                style:  Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              subtitle: Text(
                'Only include vegan meal',
                style:  Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              activeThumbColor: Theme.of(context).colorScheme.tertiary,
              contentPadding: EdgeInsets.only(left: 30, right: 20),
            ),
          ],
        ),
      ),
    );
  }

}