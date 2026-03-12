import 'package:flutter/material.dart';
import 'package:third_app/widget/expenses.dart';

// this will generat a colors for every thing in the app (text color , backgroud , buttons ,etc) with this same set of the color (light blue , dark blur , trquiz )
var kColorScheme =
    ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 0, 47, 255));

var kDarkColorScheme = ColorScheme.fromSeed(
  seedColor: const Color.fromARGB(255, 170, 255, 0),
  brightness: Brightness.dark,
);
void main() {
  runApp(
    MaterialApp(
      darkTheme: ThemeData.dark().copyWith(
        colorScheme: kDarkColorScheme,
        cardTheme: const CardTheme().copyWith(
            color: kDarkColorScheme.secondaryContainer,
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8)),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
              backgroundColor: kDarkColorScheme.primaryContainer,
              foregroundColor: kDarkColorScheme.onPrimaryContainer),
              
        ),
      ),

      theme: ThemeData().copyWith(
        // this will generat a colors for every thing in the app (text color , backgroud , buttons ,etc) with this same set of the color (light blue , dark blur , trquiz )
        colorScheme: kColorScheme,
        // you can change a single object color
        appBarTheme: const AppBarTheme().copyWith(
            backgroundColor: kColorScheme
                .onPrimaryContainer, // you can use th kColorScheme.whatEverHere to adjest the defult( onPrimaryContainer wil make the appBar color more darker from the kColorScheme you chosese)
            foregroundColor: kColorScheme.primaryContainer), // text color

        cardTheme: const CardTheme().copyWith(
            color: kColorScheme.secondaryContainer,
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8)),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
              backgroundColor: kColorScheme.primaryContainer),
        ),

        textTheme: ThemeData().textTheme.copyWith(
              titleLarge: TextStyle(
                  // titleLarge used in appBar text and large titles
                  color: kColorScheme.onSecondaryContainer,
                  fontSize: 14,
                  fontWeight: FontWeight.bold),

              //  bodyLarge:  used for lage body text

              //  headlineLarge:  more and more text editing
            ),
      ),
      // themeMode: ThemeMode.system, // it will know whan the phone is on dark mode or light mode
      home: const Expenses(),
    ),
  );
}
