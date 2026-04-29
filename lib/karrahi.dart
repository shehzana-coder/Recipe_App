import 'package:flutter/material.dart';

class KarrahiDish extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Delicious Karrahi Recipe',
          style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 69, 120, 21),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Ingredients',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: [
                  Center(
                    child: ingredientItem(
                      "Chicken: 500 grams",
                      "assets/images/chicken.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Curd (Yogurt): ¼ cup",
                      "assets/images/curd.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Ginger Garlic Paste: 1 teaspoon",
                      "assets/images/garlic.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Turmeric: ¼ teaspoon",
                      "assets/images/turmeric.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Salt: ½ teaspoon",
                      "assets/images/salt.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Chilli Powder: ½ teaspoon",
                      "assets/images/chili.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Mustard Oil: 4 tablespoons",
                      "assets/images/oil.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Bayleaf: 1",
                      "assets/images/bayleaf.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Tomatoes (roughly pureed): 2 large",
                      "assets/images/tomatoes.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Butter: 1 tablespoon",
                      "assets/images/butter.jpg",
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper method for each ingredient item
  Widget ingredientItem(String name, String imagePath) {
    return Container(
      // Fixed width instead of expanding to full width
      width: 530,
      margin: const EdgeInsets.symmetric(vertical: 12.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 1,
            blurRadius: 3,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Text on the left
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.only(left: 5.0),
              child: Text(
                name,
                style: TextStyle(fontSize: 19),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          SizedBox(width: 20),
          // Image on the right
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              imagePath,
              width: 150,
              height: 150,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
