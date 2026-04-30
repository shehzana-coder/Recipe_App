import 'package:flutter/material.dart';

class IceCreamDish extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Vanilla Ice Cream Recipe',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 100, 160, 220),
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
                      "Heavy Whipping Cream: 2 cups",
                      "assets/images/cream.png",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Whole Milk: 1 cup",
                      "assets/images/milk.png",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Granulated Sugar: ¾ cup",
                      "assets/images/sugar.png",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Vanilla Extract: 2 teaspoons",
                      "assets/images/vanilla.png",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Egg Yolks: 4 large",
                      "assets/images/egg_yolks.png",
                    ),
                  ),
                  Center(
                    child: ingredientItem(
                      "Pinch of Salt: ¼ teaspoon",
                      "assets/images/salt.jpg",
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
                  methodStep("1. In a medium saucepan, mix heavy cream, milk, sugar, and salt."),
                  methodStep("2. Heat the mixture over medium-low heat until it simmers, then remove from heat."),
                  methodStep("3. In a separate bowl, whisk the egg yolks until smooth."),
                  methodStep("4. Gradually pour half of the hot cream mixture into the egg yolks, whisking constantly."),
                  methodStep("5. Return the egg mixture back into the saucepan and cook until it thickens slightly."),
                  methodStep("6. Stir in the vanilla extract, chill the mixture thoroughly, then churn in an ice cream maker."),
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
        color: Colors.blue[50],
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
