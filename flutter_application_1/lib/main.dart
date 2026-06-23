import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MonteCarte Kiosk',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Using a dark green seed color to match the organic mountain aesthetic
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1E352F),
          background: const Color(0xFF1E352F),
        ),
        useMaterial3: true,
      ),
      home: const MonteCarteLandingPage(),
    );
  }
}

class MonteCarteLandingPage extends StatelessWidget {
  const MonteCarteLandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Smooth gradient background mimicking deep forest shades
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF254139), // Slightly lighter forest green at top
              Color(0xFF162722), // Deep rich charcoal green at bottom
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(),

                  // 1. APP ICON FRAME
                  Container(
                    width: 160,
                    height: 160,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5EBE6), // Light cream-brown background
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(32),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        // Loads the MonteCarteIcon you added to your assets folder
                        child: Image.asset(
                          'assets/images/MonteCarteIcon.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // 2. BRANDING HEADERS
                  const Text(
                    'MonteCarte',
                    style: TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                      color: Color(0xFFF5EBE6), // Soft light brown/cream
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'PURE ORIGINS • PRECISE NUTRITION',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 3.0,
                      color: Color(0xFFD7C0AE), // Muted light brown
                    ),
                  ),

                  const Spacer(),

                  // 3. SELECTION BUTTONS (Dine-In & Take-Out)
                  Row(
                    children: [
                      // DINE-IN BUTTON
                      Expanded(
                        child: _buildOrderTypeButton(
                          context: context,
                          title: 'Dine In',
                          icon: Icons.restaurant,
                          onPressed: () {
                            // TODO: Route to your menu layout page
                          },
                        ),
                      ),
                      const SizedBox(width: 20),
                      
                      // TAKE-OUT BUTTON
                      Expanded(
                        child: _buildOrderTypeButton(
                          context: context,
                          title: 'Take Out',
                          icon: Icons.local_mall,
                          onPressed: () {
                            // TODO: Route to your menu layout page
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 48),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Button Builder helper to ensure perfect symmetry and cohesive styling
  Widget _buildOrderTypeButton({
    required BuildContext context,
    required String title,
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFD7C0AE), // Light Brown earthy color
          foregroundColor: const Color(0xFF1E352F), // Dark Forest Green for text/icon
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          padding: const EdgeInsets.symmetric(vertical: 24),
          elevation: 0,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 48,
              color: const Color(0xFF1E352F),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}