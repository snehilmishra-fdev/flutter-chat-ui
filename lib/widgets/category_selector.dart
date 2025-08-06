// category_selector.dart

import 'package:flutter/material.dart';


// -----------------------------
//       CategorySelector Widget
// -----------------------------

// Stateless widget that displays a horizontal list of category options like "Messages", "Online", "Requests"
class CategorySelector extends StatelessWidget {

  // Callback function triggered when a category is tapped, passes the selected index
  final Function(int)? onCategoryChanged;

  // Constructor to allow passing the callback, with optional key
  const CategorySelector({super.key, this.onCategoryChanged});

  // -----------------------------
  //          Build Method
  // -----------------------------
  @override
  Widget build(BuildContext context) {

    return Container( // Container starts - holds the entire category selector bar

      height: 60,             // Fixed height for the category selector bar
      color: Colors.white,    // Background color is white

      child: ListView( // ListView starts - horizontally scrollable list of categories
        scrollDirection: Axis.horizontal,  // Scroll left-to-right

        // Generate exactly 3 category buttons dynamically
        children: List.generate(3, (index) {

          return GestureDetector( // GestureDetector starts - detects taps on each category
            onTap: () => onCategoryChanged?.call(index), // When tapped, call the callback with index if not null

            child: Container( // Container starts - style for each category button
              width: 100,              // Fixed width for uniform size
              alignment: Alignment.center, // Center text inside the button
              margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 12), // Space around each button

              decoration: BoxDecoration( // BoxDecoration starts - styling the button
                color: Colors.blueGrey,                 // Background color of button
                borderRadius: BorderRadius.circular(20), // Rounded corners for pill shape
              ), // BoxDecoration ends

              child: Text( // Text widget starts - label of category
                index == 0 ? 'Messages' // If index is 0, show 'Messages'
                    : index == 1 ? 'Online' // If index is 1, show 'Online'
                    : 'Requests',           // Otherwise, show 'Requests' (for index 2)
                style: const TextStyle(color: Colors.white), // Text color is white for contrast
              ), // Text widget ends
            ), // Container ends (category button)
          ); // GestureDetector ends
        }), // List.generate ends
      ), // ListView ends
    ); // Container ends (whole category selector bar)
  }
}
