import 'package:flutter/material.dart';
import 'package:palette_generator/palette_generator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'palette_storage.dart';
import 'color_names.dart';

class ResultsPage extends StatefulWidget {
  final ImageProvider uploadedImage;

  const ResultsPage({required this.uploadedImage, super.key});

  @override
  State<ResultsPage> createState() => _ResultsPageState();
}

class _ResultsPageState extends State<ResultsPage> {
  PaletteGenerator? _palette;
  final TextEditingController _nameController = TextEditingController();

  List<Color> _getPaletteColors() {
    if (_palette == null) return [];
    return _palette!.paletteColors
        .map((p) => p.color)
        .toSet()
        .take(6)
        .toList();
  }

  @override
  void initState() {
    super.initState();
    _updatePalette();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _savePalette() async {
    if (_palette == null || _nameController.text.isEmpty) return;
    await PaletteStorage.savePalette(_nameController.text, _getPaletteColors());

    // Ensure context is still valid
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Palette Saved!',
          style: GoogleFonts.prata(fontSize: 18, letterSpacing: 1),
        ),
      ),
    );
    _nameController.clear();
  }

  Future<void> _updatePalette() async {
    final PaletteGenerator palette =
        await PaletteGenerator.fromImageProvider(widget.uploadedImage, maximumColorCount: 20);
    if (!mounted) return;
    setState(() => _palette = palette);
  }

  @override
  Widget build(BuildContext context) {
    final paletteColors = _getPaletteColors();

    return Scaffold(
      backgroundColor: const Color(0xFF6D4C41),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),
            Text(
              "FASHION GENERATOR",
              style: GoogleFonts.prata(
                fontSize: 28,
                letterSpacing: 2,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: _palette == null
                    ? const Center(child: CircularProgressIndicator())
                    : Stack(
                        children: [
                          //uploaded image preview
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              image: DecorationImage(
                                image: widget.uploadedImage,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          //color swatches with names
                          Positioned(
                            bottom: 12,
                            left: 12,
                            right: 12,
                            child: Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: paletteColors.map((color) {
                                final name = getColorName(color);
                                final textColor =
                                    color.computeLuminance() > 0.5 ? Colors.black : Colors.white;

                                return Semantics(
                                  label: 'Detected color: $name',
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 6),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Text(
                                      name,
                                      style: TextStyle(
                                        color: textColor,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ],
                      ),
              ),
            ),
            const SizedBox(height: 20),
            // Palette name input
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        hintText: 'Enter palette name',
                        hintStyle: TextStyle(color: Colors.white70),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.white70),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.white),
                        ),
                      ),
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton(
                    onPressed: _savePalette,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.brown,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    ),
                    child: Text(
                      "SAVE",
                      style: GoogleFonts.prata(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Navigation buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () => context.go('/'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.brown,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    ),
                    child: Text(
                      "HOME",
                      style: GoogleFonts.prata(fontSize: 16, color: Colors.white),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => context.go('/palettes'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.brown,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    ),
                    child: Text(
                      "MY PALETTES",
                      style: GoogleFonts.prata(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
