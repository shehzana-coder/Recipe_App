import 'package:flutter/material.dart';

class BiryaniDish extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Chicken Biryani Recipe',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.amber[700],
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
                      "Basmati Rice: 2 cups",
                      "assets/images/sugar.png", // Looks like rice grains
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Yogurt: ½ cup",
                      "assets/images/curd.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Ginger Garlic Paste: 1 tablespoon",
                      "assets/images/garlic.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Tomatoes: 2 large",
                      "assets/images/tomatoes.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Oil or Ghee: 4 tablespoons",
                      "assets/images/oil.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Salt: To taste",
                      "assets/images/salt.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Biryani Masala: 2 tablespoons",
                      "assets/images/turmeric.jpg",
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
                  methodStep("1. Marinate the chicken with yogurt, ginger garlic paste, salt, and biryani masala."),
                  methodStep("2. Boil the basmati rice in salted water until 70% cooked, then drain."),
                  methodStep("3. Heat oil in a large pot, add chopped tomatoes and cook until soft."),
                  methodStep("4. Add the marinated chicken and cook until it is tender and the oil separates."),
                  methodStep("5. Layer the partially cooked rice evenly over the chicken gravy."),
                  methodStep("6. Cover the pot tightly and cook on very low heat (dum) for 15-20 minutes. Serve hot."),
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
        color: Colors.orange[50],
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
