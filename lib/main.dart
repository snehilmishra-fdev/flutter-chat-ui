import 'package:flutter/material.dart';       // Import Flutter's material design package for UI components
import 'screens/home_screen.dart';             // Import the HomeScreen widget from the screens folder

/// Main function starts here
/// Entry point of the Flutter application
void main() {
  runApp(const MyApp());                        // Run the app by launching the MyApp widget
}
/// Main function ends here

/// MyApp Widget starts here
/// This is the root widget of the entire Flutter app
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    /// MaterialApp widget starts here
    /// Provides the basic material design visual structure and theme for the app
    return MaterialApp(

      /// App title used by OS and task switchers
      title: 'Flutter Chat UI',

      /// Removes the debug banner shown on app when in debug mode
      debugShowCheckedModeBanner: false,

      /// Theme customization starts here
      /// Defines colors, fonts, and styles used throughout the app
      theme: ThemeData(

        /// ColorScheme fromSeed generates consistent color palette using a seed color
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red,          // Main seed color for generating color palette
          primary: Colors.red,            // Primary app color used for buttons, app bars, etc.
          secondary: Colors.blue,         // Secondary accent color for highlights
          surface: const Color(0xFFFBF4E1),  // Surface color used for backgrounds and cards
        ),

        /// Enable Material Design 3 style for modern UI components
        useMaterial3: true,

        /// AppBarTheme customization starts here
        /// Defines the default styling of app bars across the app
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.red,       // App bar background color set to red
          foregroundColor: Colors.white,     // Text and icons color on app bar set to white
          iconTheme: IconThemeData(color: Colors.white),  // Icon color in app bar set to white
        ),
        /// AppBarTheme customization ends here

      ),
      /// Theme customization ends here

      /// Home screen of the app set to HomeScreen widget imported above
      home: const HomeScreen(),

    );
    /// MaterialApp widget ends here
  }
}
/// MyApp Widget ends here
