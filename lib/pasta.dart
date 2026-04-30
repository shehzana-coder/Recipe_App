import 'package:flutter/material.dart';

class PastaDish extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Delicious Red Sauce Pasta',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.redAccent,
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
                      "Pasta: 250 grams",
                      "assets/images/image5.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Tomato Sauce: 1 cup",
                      "assets/images/tomatoes.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Garlic: 3 cloves (minced)",
                      "assets/images/garlic.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Olive Oil: 2 tablespoons",
                      "assets/images/oil.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Salt: 1 teaspoon",
                      "assets/images/salt.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Chili Flakes: ½ teaspoon",
                      "assets/images/chili.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Butter: 1 tablespoon",
                      "assets/images/butter.jpg",
                    ),
                  ),
                  SizedBox(height: 30),
                  Text(
                    'Method',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 10),
                  methodStep("1. Boil pasta in salted water until al dente, then drain."),
                  methodStep("2. Heat olive oil and butter in a large pan."),
                  methodStep("3. Sauté minced garlic and chili flakes until fragrant."),
                  methodStep("4. Add tomato sauce and let it simmer for 5 minutes."),
                  methodStep("5. Toss the boiled pasta in the sauce until well coated."),
                  methodStep("6. Serve hot with an optional sprinkle of cheese."),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget methodStep(String text) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 6.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 16, height: 1.5),
      ),
    );
  }

  Widget ingredientItem(String name, String imagePath) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 12.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: Colors.red[50],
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
