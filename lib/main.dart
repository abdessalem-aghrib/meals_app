import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:meals_app/screens/tabs_screen.dart';
import 'package:meals_app/widgets/animation_examples.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    ProviderScope(
      child: MaterialApp(
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            brightness: Brightness.dark,
            seedColor: Color.fromARGB(255, 131, 57, 0),
          ),
          textTheme: GoogleFonts.latoTextTheme(),
        ),
        home: TabsScreen(),
        // home: AnimationExamplesScreen(),
      ),
    ),
  );
}
