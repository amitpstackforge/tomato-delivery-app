import 'package:flutter/material.dart';

import '../models/food_nav_item.dart';
import '../widgets/food_details_section.dart';
import '../widgets/food_navigation_bar.dart';
import '../widgets/voice_search_bar.dart';

class TomatoHomePage extends StatefulWidget {
  const TomatoHomePage({super.key});

  @override
  State<TomatoHomePage> createState() => _TomatoHomePageState();
}

class _TomatoHomePageState extends State<TomatoHomePage> {
  int _selectedFoodIndex = 0;

  static const _foodItems = [
    FoodNavItem(
      label: 'Biryani',
      imageUrl: 'https://foodish-api.com/images/biryani/biryani75.jpg',
    ),
    FoodNavItem(
      label: 'Butter Chicken',
      imageUrl:
          'https://foodish-api.com/images/butter-chicken/butter-chicken4.jpg',
    ),
    FoodNavItem(
      label: 'Dosa',
      imageUrl: 'https://foodish-api.com/images/dosa/dosa63.jpg',
    ),
    FoodNavItem(
      label: 'Pasta',
      imageUrl: 'https://foodish-api.com/images/pasta/pasta9.jpg',
    ),
    FoodNavItem(
      label: 'Rice',
      imageUrl: 'https://foodish-api.com/images/rice/rice19.jpg',
    ),
    FoodNavItem(
      label: 'Burger',
      imageUrl: 'https://foodish-api.com/images/burger/burger82.jpg',
    ),
    FoodNavItem(
      label: 'Dessert',
      imageUrl: 'https://foodish-api.com/images/dessert/dessert8.jpg',
    ),
    FoodNavItem(
      label: 'Idly',
      imageUrl: 'https://foodish-api.com/images/idly/idly72.jpg',
    ),
    FoodNavItem(
      label: 'Pizza',
      imageUrl: 'https://foodish-api.com/images/pizza/pizza57.jpg',
    ),
    FoodNavItem(
      label: 'Samosa',
      imageUrl: 'https://foodish-api.com/images/samosa/samosa14.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: VoiceSearchBar(
          onMicPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Voice search will start from here.'),
              ),
            );
          },
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            FoodNavigationBar(
              items: _foodItems,
              selectedIndex: _selectedFoodIndex,
              onSelected: (index) {
                setState(() => _selectedFoodIndex = index);
              },
            ),
            Expanded(
              child: FoodDetailsSection(
                selectedFood: _foodItems[_selectedFoodIndex],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
