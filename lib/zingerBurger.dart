import 'package:flutter/material.dart';

class ZingerBurgerDish extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Zinger Burger Recipe',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 200, 80, 20),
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
                      "Chicken Breast: 500 grams",
                      "assets/images/chicken.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Burger Buns: 4 pieces",
                      "assets/images/image3.jpg",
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
                      "Red Chilli Powder: 1 teaspoon",
                      "assets/images/chili.jpg",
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
                      "Turmeric Powder: ½ teaspoon",
                      "assets/images/turmeric.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Oil for frying: as needed",
                      "assets/images/oil.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Tomatoes (sliced): 2 medium",
                      "assets/images/tomatoes.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Yogurt (for marination): ¼ cup",
                      "assets/images/curd.jpg",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Butter (for buns): 1 tablespoon",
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
                  methodStep("1. Marinate the chicken breast with yogurt, ginger garlic paste, salt, turmeric, and chilli powder."),
                  methodStep("2. Coat the marinated chicken in seasoned flour (or breadcrumbs)."),
                  methodStep("3. Deep fry the chicken in hot oil until crispy and golden brown."),
                  methodStep("4. Slice the burger buns and toast them lightly with butter."),
                  methodStep("5. Place the fried chicken, sliced tomatoes, (and any lettuce or sauce) between the toasted buns."),
                  methodStep("6. Serve hot with a side of fries!"),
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
