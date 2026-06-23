import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

void main() {
  runApp(const MyApp());
}

class AppImageInfo {
  final String imagePath;
  final String imageName;
  final String imageDescription;

  const AppImageInfo(this.imagePath, this.imageName, this.imageDescription);
}

class CakeImage extends AppImageInfo {
  final String imagePreparationTime;
  final String imageCookTime;
  final String imageServingsAmount;
  final double rating;
  final int reviewCount;

  const CakeImage(
    String imagePath,
    String imageName,
    String imageDescription,
    this.imagePreparationTime,
    this.imageCookTime,
    this.imageServingsAmount, {
    required this.rating,
    required this.reviewCount,
  }) : super(imagePath, imageName, imageDescription);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const CakeImage cake = CakeImage(
    'assets/images/pavlovacake.jpg',
    'Strawberry Pavlova',
    'Pavlova is a meringue-based dessert named after the Russian ballerina Anna Pavlova. It features a crisp crust and soft, light inside, usually topped with fruit and whipped cream.',
    '25 mins',
    '1 hr',
    '6-7 servings',
    rating: 3.5,
    reviewCount: 67,
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomePage(cake: cake),
    );
  }
}

class HomePage extends StatelessWidget {
  final CakeImage cake;

  const HomePage({super.key, required this.cake});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Beniga_Activity1'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(
              cake.imagePath,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                cake.imageName,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                cake.imageDescription,
                style: const TextStyle(fontSize: 16),
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 12.0),
              child: RatingDisplay(
                rating: cake.rating,
                reviewCount: cake.reviewCount,
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildInfoColumn(Icons.access_time, 'PREP:', cake.imagePreparationTime),
                  _buildInfoColumn(Icons.restaurant, 'COOK:', cake.imageCookTime),
                  _buildInfoColumn(Icons.local_dining, 'FEEDS:', cake.imageServingsAmount),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildInfoColumn(IconData icon, String label, String value) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.amber[600], size: 28),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class RatingDisplay extends StatelessWidget {
  final double rating;
  final int reviewCount;

  const RatingDisplay({
    super.key,
    required this.rating,
    required this.reviewCount,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        RatingBar.builder(
          initialRating: rating,
          minRating: 1,
          direction: Axis.horizontal,
          itemCount: 5,
          itemSize: 20.0,
          ignoreGestures: true,
          itemBuilder: (context, _) => const Icon(
            Icons.star,
            color: Colors.amber,
          ),
          onRatingUpdate: (rating) {},
        ),
        const SizedBox(width: 8),
        Text(
          '$reviewCount Reviews',
          style: const TextStyle(color: Colors.grey, fontSize: 14),
        ),
      ],
    );
  }
}