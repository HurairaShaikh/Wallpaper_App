import 'dart:io';

import 'package:external_path/external_path.dart';
import 'package:flutter/material.dart';

import 'package:media_scanner/media_scanner.dart';

import 'package:http/http.dart' as http;


class Fullscreen extends StatefulWidget {
  final String imageurl;
  const Fullscreen({super.key, required this.imageurl});

  @override
  State<Fullscreen> createState() => _FullscreenState();
}

class _FullscreenState extends State<Fullscreen> {
  Future<void> getwallpaper(String imageurl, context) async {
    try {
       
      final response = await http.get(Uri.parse(imageurl));
      if (response.statusCode >= 200 && response.statusCode <= 299) {
        final bytes = response.bodyBytes;
        final directory = await ExternalPath.getExternalStoragePublicDirectory(
          ExternalPath.DIRECTORY_DOWNLOAD,
        );
        final file = File("$directory/image_${DateTime.now().millisecondsSinceEpoch}.png");
        await file.writeAsBytes(bytes);

        MediaScanner.loadMedia(path: file.path);
        if (context.mounted) {
          ScaffoldMessenger.of(context).clearSnackBars();
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text("Downloaded successfully")));
        }
      }
    } catch (e) {
      print(e.toString());
    }
  }
  // getwallpaper() async {
  //   // Create instance
  //   final wallpaperManager = WallpaperManagerFlutter();

  //   // Available options for wallpaper location: homeScreen, lockScreen & bothScreens

  //   // Example: Set wallpaper on home screen
  //   try {
  //     File imageFile = File(widget.imageurl);
  //     bool result = await wallpaperManager.setWallpaper(
  //       imageFile,
  //       WallpaperManagerFlutter.homeScreen,
  //     );

  //     if (result) {
  //       print('Wallpaper set successfully!');
  //     }
  //   } catch (e) {
  //     print('Error setting wallpaper: $e');
  //   }
  // }

  // Create instance
  // Future<void> getwallpaper() async {
  //   final wallpaperManager = WallpaperManagerFlutter();

  //   // Available options for wallpaper location: homeScreen, lockScreen & bothScreens

  //   // Example: Set wallpaper on home screen
  //   try {
  //     int location = WallpaperManagerFlutter.homeScreen;
  //     var file = await DefaultCacheManager().getSingleFile(widget.imageurl);
  //     var result = await wallpaperManager.setWallpaper(file.path, location);
  //   } catch (e) {
  //     print('Error setting wallpaper: $e ');
  //   }
  // }

  // Future<void> setWallapper(String imageurl, context) async {
  //   ScaffoldMessenger.of(
  //     context,
  //   ).showSnackBar(const SnackBar(content: Text("Downloading Started")));
  //   try {
  //     var imageu = await ImageDownloader.downloadImage(imageurl);
  //     if (imageu == null) {
  //       return;
  //     }
  //     var path = ImageDownloader.findPath(imageurl);
  //     ScaffoldMessenger.of(
  //       context,
  //     ).showSnackBar(const SnackBar(content: Text("Image Downloading")));
  //   } catch (e) {
  //     throw "An invalid error occured";
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        // excludeHeaderSemantics: t,
      ),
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
                onPressed: () {
                  getwallpaper(widget.imageurl, context);
                },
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
