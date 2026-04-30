import 'package:flutter/material.dart';

class ChickenPizzaDish extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Chicken Pizza Recipe',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 180, 40, 40),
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
                      "Chicken (boneless, diced): 300 grams",
                      "assets/images/chicken.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Pizza Dough: 1 ball (250g)",
                      "assets/images/pizza_dough.png",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Tomato Sauce: ½ cup",
                      "assets/images/tomatoes.jpg",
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
                      "Red Chilli Powder: 1 teaspoon",
                      "assets/images/chili.jpg",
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
                      "Turmeric: ¼ teaspoon",
                      "assets/images/turmeric.jpg",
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
                      "Yogurt (for marination): 2 tablespoons",
                      "assets/images/curd.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Butter (for crust): 1 tablespoon",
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
                  methodStep("1. Marinate the diced chicken with yogurt, garlic paste, turmeric, chili powder, and salt."),
                  methodStep("2. Cook the marinated chicken in a pan with 1 tbsp of olive oil until fully cooked."),
                  methodStep("3. Roll out the pizza dough on a floured surface to your desired thickness."),
                  methodStep("4. Spread the tomato sauce evenly over the dough, and brush the edges with butter."),
                  methodStep("5. Top with the cooked chicken pieces (and cheese if you like)."),
                  methodStep("6. Bake in a preheated oven at 220°C for 15-20 minutes until the crust is golden."),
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
