import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
// Import the secondpage.dart file
import 'secondpage.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Remove debug banner
      theme: ThemeData(primarySwatch: Colors.orange, fontFamily: 'Roboto'),
      // Wrap the entire app in a mobile-frame widget for web
      builder: (context, child) {
        if (kIsWeb) {
          return _MobileWebFrame(child: child!);
        }
        return child!;
      },
      home: SplashScreen(),
    );
  }
}

class SplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          // Background image
          image: DecorationImage(
            image: AssetImage('assets/images/myimage.jpg'),
            fit: BoxFit.cover,
          ),
          // Gradient overlay on top of the image
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.blue.shade700.withOpacity(0.8),
              Colors.blue.shade500.withOpacity(0.8),
            ],
          ),
          // This combines both the image and gradient
          backgroundBlendMode: BlendMode.darken,
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Cooking icon in a circle
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 90, 107, 5),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10.0,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: Icon(
                    Icons.restaurant, // Cooking/food icon
                    size: 90,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(height: 30),

              // App Title with Shadow
              Text(
                'TastyBytes',
                style: TextStyle(
                  color: const Color.fromARGB(255, 221, 11, 11),
                  fontSize: 46,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w900,
                  shadows: [
                    Shadow(
                      blurRadius: 10.0,
                      color: Colors.black.withOpacity(0.6),
                      offset: Offset(3, 3),
                    ),
                  ],
                ),
              ),

              // App Description with Shadow
              Text(
                'Quick Recipes, Big Flavors.',
                style: TextStyle(
                  color: const Color.fromARGB(255, 221, 11, 11),
                  fontSize: 18,
                  fontStyle: FontStyle.italic,
                  shadows: [
                    Shadow(
                      blurRadius: 5.0,
                      color: Colors.black.withOpacity(0.4),
                      offset: Offset(2, 2),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 60),

              // Navigation Button - Updated to navigate to RecipesPage from secondpage.dart
              ElevatedButton(
                onPressed: () {
                  // Navigate to the RecipesPage from secondpage.dart
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => RecipesPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 45, vertical: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Text(
                  'Get Started',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// On web, constrains the app to a centered 390x844 mobile frame
/// so it looks like a phone app instead of stretching full-browser.
class _MobileWebFrame extends StatelessWidget {
  final Widget child;
  const _MobileWebFrame({required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1a1a2e), // Dark background outside phone
      body: Center(
        child: Container(
          width: 390,
          height: 844,
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(40),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.6),
                blurRadius: 40,
                spreadRadius: 10,
              ),
            ],
          ),
          child: Stack(
            children: [
              // The actual app content
              child,
              // Phone frame border overlay
              IgnorePointer(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.15),
                      width: 1.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
