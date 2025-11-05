import 'package:flutter/material.dart';
import '../screens/homepage.dart';

void main() {
  runApp(WallpaperApp());
}

class WallpaperApp extends StatelessWidget {
  const WallpaperApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Wallpaper App', 
    home: HomeScreen(),
    );
  }
}
