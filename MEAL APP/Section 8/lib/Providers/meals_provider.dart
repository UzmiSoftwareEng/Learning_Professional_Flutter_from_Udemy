import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:home_screen/data/dummy_data.dart';

final mealsProvider = Provider((ref) {
  return dummyMeals;
});