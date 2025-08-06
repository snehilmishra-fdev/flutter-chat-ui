import 'package:flutter/material.dart';

/// GroupSelector widget starts here
/// A horizontal selector for different groups, highlights the selected one
class GroupSelector extends StatefulWidget {

  /// List of group names to display as options
  final List<String> groups;

  /// Callback to notify when a group is selected
  final ValueChanged<int>? onGroupSelected;

  /// Constructor with required groups and optional callback
  const GroupSelector({
    super.key,
    required this.groups,
    this.onGroupSelected,
  });

  /// Create mutable state for this widget
  @override
  State<GroupSelector> createState() => _GroupSelectorState();
}
/// GroupSelector widget ends here


/// State class for GroupSelector widget starts here
class _GroupSelectorState extends State<GroupSelector> {

  /// Index of the currently selected group, default is 0 (first group)
  int selectedIndex = 0;

  /// Build method to describe UI, called every time setState is invoked
  @override
  Widget build(BuildContext context) {

    /// Fetch the primary color from the current theme for consistent coloring
    final primary = Theme.of(context).primaryColor;

    /// Container widget to hold the whole horizontal group selector bar
    return Container(

      /// Background color set to primary color of app's theme
      color: primary,

      /// Fixed height of 56 pixels for the selector bar
      height: 56,

      /// ListView.builder to create a horizontally scrollable list of groups
      child: ListView.builder(

        /// Scroll direction is horizontal to scroll left-right
        scrollDirection: Axis.horizontal,

        /// Number of items to create equals the number of groups
        itemCount: widget.groups.length,

        /// Padding on left and right edges of the list
        padding: const EdgeInsets.symmetric(horizontal: 12),

        /// Builder function to create each group item widget
        itemBuilder: (context, index) {

          /// Check if current item is the selected group
          final isSelected = index == selectedIndex;

          /// GestureDetector to detect taps on each group item
          return GestureDetector(

            /// On tap, update selectedIndex and call callback if provided
            onTap: () {
              setState(() => selectedIndex = index);
              widget.onGroupSelected?.call(index);
            },

            /// Container wraps the group name text and selection indicator
            child: Container(

              /// Margin between items to separate them horizontally
              margin: const EdgeInsets.symmetric(horizontal: 8),

              /// Padding inside container to give space around text
              padding: const EdgeInsets.symmetric(horizontal: 16),

              /// Align children (text + indicator) at center horizontally and vertically
              alignment: Alignment.center,

              /// Column to stack the group name text and underline indicator vertically
              child: Column(

                /// Center the children vertically inside the column
                mainAxisAlignment: MainAxisAlignment.center,

                /// List of children widgets inside the column
                children: [

                  /// Text widget displays the group name
                  Text(
                    widget.groups[index],
                    style: TextStyle(
                      /// White color for selected group, lighter white otherwise
                      color: isSelected ? Colors.white : Colors.white60,

                      /// Font size for text
                      fontSize: 19,

                      /// Bold font weight if selected, normal otherwise
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),

                  /// SizedBox for spacing between text and underline
                  const SizedBox(height: 4),

                  /// AnimatedContainer for smooth animation of underline when selected/deselected
                  AnimatedContainer(

                    /// Duration of the animation in milliseconds
                    duration: const Duration(milliseconds: 300),

                    /// Height of underline, fixed at 2 pixels
                    height: 2,

                    /// Width changes from 0 (hidden) to 20 (visible) based on selection
                    width: isSelected ? 20 : 0,

                    /// White color underline
                    color: Colors.white,
                  ),
                ],
              ), // End Column
            ), // End Container for group item
          ); // End GestureDetector
        },
      ), // End ListView.builder
    ); // End Container for group selector bar
  }
}
/// State class for GroupSelector widget ends here
