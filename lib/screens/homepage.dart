// ignore_for_file: use_super_parameters

import 'package:flutter/material.dart';

void main() {
  runApp(const WallpaperSelectorApp());
}

class WallpaperSelectorApp extends StatelessWidget {
  const WallpaperSelectorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wallpaper Selector App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFFFFFF),
        fontFamily: 'SF Pro Display',
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 48.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              RichText(
                text: TextSpan(
                  children: [
                    const TextSpan(
                      text: 'Discover ',
                      style: TextStyle(
                        fontFamily: 'Clash Display',
                        fontSize: 60,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFFE86A33),
                        height: 1.1,
                        letterSpacing: -1.0,
                      ),
                    ),
                    TextSpan(
                      text: 'Beautiful Wallpapers',
                      style: TextStyle(
                        fontFamily: 'Clash Display',
                        fontSize: 60,
                        fontWeight: FontWeight.w500,
                        height: 1.1,
                        letterSpacing: -1.0,
                        foreground:
                            Paint()
                              ..shader = const LinearGradient(
                                colors: [Color(0xFFFBB03B), Color(0xFFEC0C43)],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ).createShader(
                                Rect.fromLTWH(0.0, 0.0, 400.0, 70.0),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Discover curated collections of stunning wallpapers. Browse by\ncategory, preview in full-screen, and set your favorites.',
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFF5C5C5C),
                  height: 1.5,
                  letterSpacing: 0.2,
                ),
              ),
              const SizedBox(height: 64),

              // Categories Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Categories',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF1A1A1A),
                      letterSpacing: -0.5,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFF8C8C8C),
                      padding: EdgeInsets.zero,
                    ),
                    child: const Text(
                      'See All',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Categories Grid
              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 24,
                mainAxisSpacing: 24,
                childAspectRatio: 1.5,
                children: const [
                  CategoryCard(
                    title: 'Nature',
                    description: 'Mountains, Forest and Landscapes',
                    count: '3 wallpapers',
                    imageAsset: 'assets/images/nature.jpg',
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0x00000000), Color(0x99000000)],
                    ),
                  ),
                  CategoryCard(
                    title: 'Abstract',
                    description: 'Modern Geometric and artistic designs',
                    count: '4 wallpapers',
                    imageAsset: 'assets/images/abstract.jpg',
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0x00000000), Color(0x66000000)],
                    ),
                  ),
                  CategoryCard(
                    title: 'Urban',
                    description: 'Cities, architecture and street',
                    count: '6 wallpapers',
                    imageAsset: 'assets/images/urban.jpg',
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0x00000000), Color(0xAA000000)],
                    ),
                  ),
                  CategoryCard(
                    title: 'Space',
                    description: 'Cosmos, planets, and galaxies',
                    count: '3 wallpapers',
                    imageAsset: 'assets/images/space.jpg',
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0x00000000), Color(0xBB000000)],
                    ),
                  ),
                  CategoryCard(
                    title: 'Minimalist',
                    description: 'Clean, simple, and elegant',
                    count: '6 wallpapers',
                    imageAsset: 'assets/images/minimalistic.jpg',
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0x00000000), Color(0x77000000)],
                    ),
                  ),
                  CategoryCard(
                    title: 'Animals',
                    description: 'Wildlife and nature photography',
                    count: '4 wallpapers',
                    imageAsset: 'assets/images/animals.jpg',
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0x00000000), Color(0x88000000)],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ✅ UPDATED CATEGORY CARD
class CategoryCard extends StatefulWidget {
  final String title;
  final String description;
  final String count;
  final String imageAsset;
  final LinearGradient gradient;

  const CategoryCard({
    Key? key,
    required this.title,
    required this.description,
    required this.count,
    required this.imageAsset,
    required this.gradient,
  }) : super(key: key);

  @override
  State<CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<CategoryCard> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.identity()..scale(isHovered ? 1.02 : 1.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // ✅ Background Image
              Image.asset(widget.imageAsset, fit: BoxFit.cover),

              // ✅ Gradient Overlay
              Container(decoration: BoxDecoration(gradient: widget.gradient)),

              // ✅ Content
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    // ✅ Title - Poppins SemiBold (600)
                    Text(
                      widget.title,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                        fontSize: 32,
                        color: Colors.white,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 4),

                    // ✅ Description - Poppins Regular (400)
                    Text(
                      widget.description,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 15,
                        color: Colors.white.withAlpha(230),
                        height: 1.3,
                        letterSpacing: 0.1,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // ✅ Count - Poppins Regular (400)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(51),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withAlpha(76),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        widget.count,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          fontSize: 13,
                          color: Colors.white.withAlpha(242),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
