import 'package:flutter/material.dart';
import 'palette_storage.dart';
import 'package:go_router/go_router.dart';

class PalettesPage extends StatefulWidget {
  const PalettesPage({super.key});

  @override
  State<PalettesPage> createState() => _PalettesPageState();
}

class _PalettesPageState extends State<PalettesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Saved Palettes"),
        backgroundColor: Colors.brown,
      ),
      //load palettes async
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: PaletteStorage.loadPalettes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No saved palettes yet"));
          }

          final palettes = snapshot.data!;
          //display saved palettes in a list
          return ListView.builder(
            itemCount: palettes.length,
            itemBuilder: (context, index) {
              final palette = palettes[index];
              //convert stores hex back into colors
              final colors = (palette['colors'] as List)
                  .map((c) => Color(int.parse(c as String, radix: 16)))
                  .toList();

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  title: Text(
                    palette['name'],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  //display color swatches
                  subtitle: Row(
                    children: colors.map((c) {
                      return Container(
                        width: 24,
                        height: 24,
                        margin: const EdgeInsets.only(right: 4, top: 4),
                        decoration: BoxDecoration(
                          color: c,
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: Colors.black12),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: () {
            context.go('/'); // go back to home
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.brown,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
          child: const Text(
            "HOME",
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
