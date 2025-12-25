import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  File? _imageFile;
  final ImagePicker _picker = ImagePicker();

  Future<void> _uploadImage() async {
    try {
      final picked = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85, //reduces file size (my computer needs this)
      );

      if (picked != null) {
        setState(() {
          _imageFile = File(picked.path); //saved image locally 
        });
      }
    } catch (e) {
      debugPrint('Upload error: $e');
    }
  }

  Future<void> _takePhoto() async {
    try {
      final picked = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
      );

      if (picked != null) {
        setState(() {
          _imageFile = File(picked.path);
        });
      }
    } catch (e) {
      debugPrint('Camera error: $e');
    }
  }

  void _goToResults() {
  if (_imageFile == null) return;
  //use fileImage to covert file for results page 
  context.go('/results', extra: FileImage(_imageFile!), );
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          //background image
          Image.asset(
            'assets/images/homebackground.jpg',
            fit: BoxFit.cover,
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "FASHION COLOR GENERATOR",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.prata(
                    fontSize: 32,
                    letterSpacing: 2,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 40),

                //user can take a picture of their outfit in the app
                ElevatedButton(
                  onPressed: _takePhoto,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.brown,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 14,
                    ),
                  ),
                  child: Text(
                    "TAKE PHOTO",
                    style: GoogleFonts.prata(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                ElevatedButton(
                  onPressed: _uploadImage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.brown,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 14,
                    ),
                  ),
                  child: Text(
                    "UPLOAD OUTFIT",
                    style: GoogleFonts.prata(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                //go to results, disabled if user hasnt uploaded outfit
                ElevatedButton(
                  onPressed: _imageFile == null ? null : _goToResults,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 14,
                    ),
                  ),
                  child: Text(
                    "GET RESULTS",
                    style: GoogleFonts.prata(
                      fontSize: 18,
                      color: Colors.brown,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                //go to saved palettes
                ElevatedButton(
                  onPressed: () => context.go('/palettes'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.brown.shade700,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 14,
                    ),
                  ),
                  child: Text(
                    "MY PALETTES",
                    style: GoogleFonts.prata(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
