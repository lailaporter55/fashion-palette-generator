import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home.dart'; 
import 'results.dart'; 
import 'palettes.dart';
import 'package:go_router/go_router.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final GoRouter router = GoRouter(
      //routers for results page and home page
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const HomePage(),
        ), 
        GoRoute(
          path: '/results', 
          builder: (context, state) {
            //passing the image to the results page
            final ImageProvider image = state.extra as ImageProvider; 
            return ResultsPage(uploadedImage: image); 
          },

        ),
        GoRoute(
          path: '/palettes', 
          builder: (context, state) {
            //passing theimage to the results page
            return PalettesPage();
          },

        ),
      ],
    );
    return MaterialApp.router(
      routerConfig: router,
      debugShowCheckedModeBanner: false, 
      title: "Fashion Palette Generator", 
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xFF6D4C41),
        textTheme: GoogleFonts.prataTextTheme(),
      ), 
    );
  }
}

