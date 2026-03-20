

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:wallpaper_manager_flutter/wallpaper_manager_flutter.dart';

class Fullscreen extends StatefulWidget {
  final String imageurl;
  const Fullscreen({super.key, required this.imageurl});

  @override
  State<Fullscreen> createState() => _FullscreenState();
}

class _FullscreenState extends State<Fullscreen> {


getwallpaper() async{
  // Create instance
final wallpaperManager = WallpaperManagerFlutter();

// Available options for wallpaper location: homeScreen, lockScreen & bothScreens

// Example: Set wallpaper on home screen
try {
  File imageFile = File('path_to_your_image.jpg');
  bool result = await wallpaperManager.setWallpaper(
    imageFile,
    WallpaperManagerFlutter.homeScreen,
  );

  if (result) {
    print('Wallpaper set successfully!');
  }
} catch (e) {
  print('Error setting wallpaper: $e');
}
}
  
  // Create instance
  // Future<void> getwallpaper() async {
  //   final wallpaperManager = WallpaperManagerFlutter();

  //   // Available options for wallpaper location: homeScreen, lockScreen & bothScreens

  //   // Example: Set wallpaper on home screen
  //   try {
  //     int location = WallpaperManagerFlutter.homeScreen;
  //     var file = await DefaultCacheManager().getSingleFile(widget.imageurl);
  //     var result =await wallpaperManager.setWallpaper(file.path, location);
  //   } catch (e) {
  //     print('Error setting wallpaper: $e ');
  //   }
  // }
  // Future<void> setWallapper(String imageurl, context) async {
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     const SnackBar(
  //       content: Text("Downloading Started"),
  //     ),
  //   );
  //   try {
  //     var imageu = await ImageDownloader.downloadImage(imageurl);
  //     if (imageu == null) {
  //       return;
  //     }
  //     var path = ImageDownloader.findPath(imageurl);
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text("Image Downloading"),
  //       ),
  //     );
  //   } catch (e) {
  //     throw "An invalid error occured";
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(widget.imageurl, fit: BoxFit.cover),
          Align(
            alignment: Alignment.bottomCenter,
            child: SizedBox(
              height: 40,
              width: 250,
              child: ElevatedButton(
                onPressed: getwallpaper(),   
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 40),
                  backgroundColor: Colors.transparent,
                ),
                child: const Center(
                  child: Text(
                    "Set Wallpaper",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
