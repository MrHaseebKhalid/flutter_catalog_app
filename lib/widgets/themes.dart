import "package:flutter/material.dart";
import "package:google_fonts/google_fonts.dart";
import "package:velocity_x/velocity_x.dart";

class MyThemes {
  static ThemeData get lightTheme => ThemeData(
    cardColor: Colors.white,
    focusColor: lightBluishColor,
    canvasColor: lightCreamColor,
    hintColor: lightBluishColor,
    splashColor: creamColor,
    primarySwatch: Colors.deepPurple,
    fontFamily: GoogleFonts.poppins().fontFamily,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      iconTheme: IconThemeData(color: Colors.black),
      centerTitle: true,
      elevation: 0.0,
      titleTextStyle: TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.bold,
        fontSize: 23,
      ),
    ),
  );

  static ThemeData get darkTheme => ThemeData(
    brightness: Brightness.dark,
    cardColor: Colors.black,
    focusColor: lightIndigoColor,
    canvasColor: darkGreyColor,
    hintColor: Colors.white,
    splashColor: ligthGreyColor,
    primarySwatch: Colors.deepPurple,
    fontFamily: GoogleFonts.poppins().fontFamily,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      iconTheme: IconThemeData(color: Colors.white),
      centerTitle: true,
      elevation: 0.0,
      titleTextStyle: TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.bold,
        fontSize: 23,
      ),
    ),
  );

  static Color lightCreamColor = Color.fromARGB(255, 235, 233, 233);
  static Color creamColor = Color.fromARGB(255, 220, 219, 219);
  static Color darkBluishColor = Color.fromARGB(255, 22, 12, 72);
  static Color lightBluishColor = Color.fromARGB(255, 24, 10, 91);
  // static Color lightBlueColor = Color.fromARGB(255, 13, 56, 135);
  static Color darkGreyColor = Vx.gray900;
  static Color ligthGreyColor = Vx.gray700;
  static Color lightIndigoColor = Vx.indigo500;
}
