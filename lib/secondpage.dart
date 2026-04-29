import 'package:flutter/material.dart';
import 'karrahi.dart'; // Importing the karrahi.dart file

class RecipesPage extends StatelessWidget {
  final List<Recipe> recipes = [
    Recipe(
      id: '1',
      name: 'Chicken Krrahi',
      imageUrl: 'assets/images/image1.jpg',
      cookTime: '25 min',
      difficulty: 'Medium',
      description: 'A spicy and flavorful chicken dish.',
      rating: 4.5,
      cost: '\$15',
    ),
    Recipe(
      id: '2',
      name: 'Ice Cream IN Vanila Flavour',
      imageUrl: 'assets/images/image2.jpg',
      cookTime: '35 min',
      difficulty: 'Medium',
      description: 'Frozen sweet dessert.',
      rating: 4.7,
      cost: '\$10',
    ),
    Recipe(
      id: '3',
      name: 'Zinger Burger',
      imageUrl: 'assets/images/image3.jpg',
      cookTime: '15 min',
      difficulty: 'Easy',
      description: 'Patty in a bun.',
      rating: 4.3,
      cost: '\$15',
    ),
    Recipe(
      id: '4',
      name: 'Chicken Pizza',
      imageUrl: 'assets/images/image4.jpg',
      cookTime: '20 min',
      difficulty: 'Easy',
      description: 'Baked flatbread with toppings..',
      rating: 4.6,
      cost: '\$20',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(65.0), // Increased height for the AppBar
        child: AppBar(
          title: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Text(
              'Dishes That You May Want',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                color: Colors.white,
                fontSize:
                    22, // Slightly increased font size for better visibility
              ),
            ),
          ),
          centerTitle: true,
          backgroundColor: const Color.fromARGB(255, 148, 96, 18),
          elevation: 4, // Added some elevation for a nice shadow effect
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 2.5,
            crossAxisSpacing: 15,
            mainAxisSpacing: 14,
          ),
          itemCount: 4,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                if (recipes[index].name == 'Chicken Krrahi') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder:
                          (context) =>
                              KarrahiDish(), // Navigate to karrahi.dart
                    ),
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder:
                          (context) => RecipeDetailPage(recipe: recipes[index]),
                    ),
                  );
                }
              },
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 8.0),
                padding: const EdgeInsets.all(10.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 1,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Text(
                        recipes[index].name,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Text(
                        recipes[index].description,
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Container(
                      height: 100,
                      width: 100,
                      margin: const EdgeInsets.only(bottom: 8.0),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.orange.withOpacity(0.1),
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          recipes[index].imageUrl,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// Recipe Detail Page
class RecipeDetailPage extends StatelessWidget {
  final Recipe recipe;

  const RecipeDetailPage({Key? key, required this.recipe}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(
          65.0,
        ), // Increased height for detail page AppBar too
        child: AppBar(
          title: Text(
            recipe.name,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          backgroundColor: Colors.orange,
          elevation: 4,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              recipe.imageUrl,
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recipe.name,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    recipe.description,
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Recipe data model
class Recipe {
  final String id;
  final String name;
  final String imageUrl;
  final String cookTime;
  final String difficulty;
  final String description;
  final double rating;
  final String cost;

  Recipe({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.cookTime,
    required this.difficulty,
    required this.description,
    required this.rating,
    required this.cost,
  });
}
