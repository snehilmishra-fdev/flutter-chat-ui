import 'dart:math';                      // Import math for trigonometry (sin, cos, pi)
import 'package:flutter/material.dart'; // Import Flutter UI toolkit

// -------------------- FavoriteContacts Widget --------------------
class FavoriteContacts extends StatefulWidget {
  const FavoriteContacts({super.key});

  @override
  State<FavoriteContacts> createState() => _FavoriteContactsState();
}

// -------------------- State class with animation --------------------
class _FavoriteContactsState extends State<FavoriteContacts>
    with SingleTickerProviderStateMixin {     // SingleTickerProviderStateMixin provides vsync for animations

  // List of favorite contacts with name and profile picture URL
  final List<Map<String, String>> favoriteContacts = [
    {'name': 'Alice', 'imageUrl': 'https://i.pravatar.cc/150?img=47'},
    {'name': 'Bob', 'imageUrl': 'https://i.pravatar.cc/150?img=32'},
    {'name': 'Charlie', 'imageUrl': 'https://i.pravatar.cc/150?img=56'},
    {'name': 'Daisy', 'imageUrl': 'https://i.pravatar.cc/150?img=65'},
    {'name': 'Eve', 'imageUrl': 'https://i.pravatar.cc/150?img=68'},
    {'name': 'Frank', 'imageUrl': 'https://i.pravatar.cc/150?img=12'},
    {'name': 'Grace', 'imageUrl': 'https://i.pravatar.cc/150?img=19'},
    {'name': 'Henry', 'imageUrl': 'https://i.pravatar.cc/150?img=42'},
  ];

  int? _selectedIndex;                     // Currently selected contact index for popup (nullable)
  late AnimationController _animationController;  // Controls animation timing

  // -------------------- initState: initialize animation controller --------------------
  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,                         // Provides ticker for smooth animations
      duration: const Duration(milliseconds: 600), // Animation lasts 600 milliseconds
    );
  }

  // -------------------- dispose: cleanup animation controller --------------------
  @override
  void dispose() {
    _animationController.dispose();       // Dispose controller to free resources
    super.dispose();
  }

  // -------------------- Show popup and start animation --------------------
  void _showPopup(int index) {
    setState(() => _selectedIndex = index);  // Set selected contact index
    _animationController.forward();           // Play animation forward
  }

  // -------------------- Hide popup and reverse animation --------------------
  void _hidePopup() {
    _animationController.reverse().then((_) {  // Play animation backward
      setState(() => _selectedIndex = null);   // Reset selected index to hide popup
    });
  }

  // -------------------- Build method: builds UI --------------------
  @override
  Widget build(BuildContext context) {
    return Stack(           // Stack allows overlaying popup on main content
      children: [

        // -------- Main content (Column) starts --------
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,   // Align children to start horizontally
          children: [

            // -------- Header Row starts --------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween, // Space between title and menu

                children: [
                  // Title Text
                  const Text(
                    'Favorite Contacts',
                    style: TextStyle(
                      color: Colors.blueGrey,
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.0,
                    ),
                  ),

                  // Popup menu button (3 dots icon)
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.more_horiz, color: Colors.blueGrey),

                    // Items in popup menu
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        value: 'add',
                        child: Row(
                          children: const [
                            Icon(Icons.favorite_border, color: Colors.red), // Add icon
                            SizedBox(width: 8),
                            Text('Add to Favorites'),
                          ],
                        ),
                      ),

                      PopupMenuItem(
                        value: 'remove',
                        child: Row(
                          children: const [
                            Icon(Icons.favorite, color: Colors.red),         // Remove icon
                            SizedBox(width: 8),
                            Text('Remove from Favorites'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // -------- Header Row ends --------


            // -------- Horizontal contacts list starts --------
            SizedBox(
              height: 120.0,                         // Fixed height for contact list

              child: ListView.builder(
                scrollDirection: Axis.horizontal,  // Scroll horizontally
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                physics: const BouncingScrollPhysics(), // Bounce effect on scroll

                itemCount: favoriteContacts.length, // Number of contacts

                itemBuilder: (context, index) {
                  final contact = favoriteContacts[index];

                  return Container(
                    width: 80.0,                     // Fixed width per contact
                    margin: const EdgeInsets.symmetric(horizontal: 8.0),

                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [

                        // Circle avatar wrapped in tap detector
                        GestureDetector(
                          onTap: () => _showPopup(index),  // Show popup on tap

                          child: CircleAvatar(
                            radius: 35.0,
                            backgroundImage: NetworkImage(contact['imageUrl']!), // Load image from URL
                          ),
                        ),

                        // Contact name text below avatar
                        Text(
                          contact['name']!,
                          overflow: TextOverflow.ellipsis,    // Ellipsis if text too long
                          textAlign: TextAlign.center,         // Center text
                          style: TextStyle(
                            color: Colors.blueGrey[700],
                            fontSize: 14.0,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            // -------- Horizontal contacts list ends --------
          ],
        ),
        // -------- Main content (Column) ends --------


        // -------- Popup overlay starts --------
        if (_selectedIndex != null) _buildPopup(context),
        // -------- Popup overlay ends --------
      ],
    );
  }

  // -------------------- Build popup widget --------------------
  Widget _buildPopup(BuildContext context) {
    final contact = favoriteContacts[_selectedIndex!];   // Selected contact

    const double size = 320;                             // Popup size square (width and height)
    final Offset center = Offset(size / 2, size / 2);   // Center point in popup box
    final double radius = size / 2;                      // Radius of popup circle
    final double buttonRadius = radius * 0.8;            // Distance buttons orbit around center

    // Data for popup buttons with angle, icon, label, color, and action on tap
    final buttonData = [
      {
        'angle': 120.0,              // Position on circle in degrees
        'icon': Icons.message,
        'label': 'Message',
        'color': Colors.deepPurpleAccent,
        'action': () {
          _hidePopup();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Message ${contact['name']}')),
          );
        }
      },
      {
        'angle': 0.0,
        'icon': Icons.videocam,
        'label': 'Video Call',
        'color': Colors.teal,
        'action': () {
          _hidePopup();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Video Call ${contact['name']}')),
          );
        }
      },
      {
        'angle': 240.0,
        'icon': Icons.call,
        'label': 'Audio Call',
        'color': Colors.redAccent,
        'action': () {
          _hidePopup();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Audio Call ${contact['name']}')),
          );
        }
      },
    ];

    // Fade animation for the popup container
    return FadeTransition(
      opacity: CurvedAnimation(
        parent: _animationController,        // Controls fade animation progress
        curve: Curves.easeInOut,              // Smooth ease in and out
      ),

      // Detect tap outside buttons to close popup
      child: GestureDetector(
        onTap: _hidePopup,

        // Dark translucent background
        child: Container(
          color: Colors.black54,               // Semi-transparent black overlay
          alignment: Alignment.center,         // Center popup contents

          child: SizedBox(
            width: size,
            height: size,

            // Stack to overlay avatar and buttons
            child: Stack(
              alignment: Alignment.center,     // Center widgets by default

              children: [

                // ---------- Center Avatar starts ----------
                CircleAvatar(
                  radius: 70,
                  backgroundImage: NetworkImage(contact['imageUrl']!),
                  backgroundColor: Colors.white,
                ),
                // ---------- Center Avatar ends ----------


                // ---------- Animated buttons start ----------
                ...List.generate(buttonData.length, (index) {
                  final data = buttonData[index];

                  final angleDeg = data['angle'] as double;        // Angle in degrees
                  final icon = data['icon'] as IconData;
                  final label = data['label'] as String;
                  final color = data['color'] as Color;
                  final action = data['action'] as VoidCallback;

                  // Convert angle to radians for math
                  final double angleRad = (angleDeg - 90) * pi / 180;

                  // Animation timing intervals for stagger effect
                  final startInterval = index * 0.15;
                  final endInterval = startInterval + 0.6;

                  // Animate radius from 0 to buttonRadius (orbit distance)
                  final Animation<double> radiusAnim = Tween(begin: 0.0, end: buttonRadius)
                      .animate(
                    CurvedAnimation(
                      parent: _animationController,
                      curve: Interval(startInterval, endInterval, curve: Curves.easeOutBack),
                    ),
                  );

                  // Animate scale from 0 (invisible) to 1 (full size)
                  final Animation<double> scaleAnim = Tween(begin: 0.0, end: 1.0)
                      .animate(
                    CurvedAnimation(
                      parent: _animationController,
                      curve: Interval(startInterval, endInterval, curve: Curves.easeOutBack),
                    ),
                  );

                  // Animate opacity from transparent (0) to fully visible (1)
                  final Animation<double> opacityAnim = Tween(begin: 0.0, end: 1.0)
                      .animate(
                    CurvedAnimation(
                      parent: _animationController,
                      curve: Interval(startInterval, endInterval, curve: Curves.easeIn),
                    ),
                  );

                  // AnimatedBuilder rebuilds button each animation frame
                  return AnimatedBuilder(
                    animation: _animationController,

                    builder: (context, child) {

                      // Current radius for this frame of animation
                      final currentRadius = radiusAnim.value;

                      // Calculate button position using circle math
                      final posX = center.dx + currentRadius * cos(angleRad);
                      final posY = center.dy + currentRadius * sin(angleRad);

                      return Positioned(
                        left: posX - 32,     // Position button, offset by half button size (64/2)
                        top: posY - 32,

                        child: Opacity(
                          opacity: opacityAnim.value,   // Fade button in

                          child: Transform.scale(
                            scale: scaleAnim.value,     // Scale button size animation

                            // Detect taps on this button
                            child: GestureDetector(
                              onTap: action,

                              child: Column(
                                mainAxisSize: MainAxisSize.min,   // Wrap size vertically

                                children: [

                                  // Circular button with color and shadow
                                  Container(
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: color,

                                      boxShadow: [
                                        BoxShadow(
                                          color: color.withOpacity(0.6),  // Shadow color with opacity
                                          blurRadius: 10,
                                          offset: const Offset(0, 4),       // Shadow below button
                                        ),
                                      ],
                                    ),

                                    padding: const EdgeInsets.all(14),  // Padding inside button

                                    child: Icon(
                                      icon,
                                      size: 32,
                                      color: Colors.white,                // Icon color white
                                    ),
                                  ),

                                  const SizedBox(height: 6),              // Space between icon and label

                                  // Label text under icon
                                  Text(
                                    label,
                                    style: const TextStyle(
                                      color: Colors.white,                // White text for contrast
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }),
                // ---------- Animated buttons end ----------
              ],
            ),
          ),
        ),
      ),
    );
  }

  // -------------------- Helper method: darken a color by amount --------------------
  Color _darken(Color color, [double amount = .1]) {
    final hsl = HSLColor.fromColor(color);                // Convert color to HSL (Hue, Saturation, Lightness)
    final hslDark = hsl.withLightness(
      (hsl.lightness - amount).clamp(0.0, 1.0),           // Decrease lightness but keep between 0 and 1
    );
    return hslDark.toColor();                              // Convert back to normal Color
  }
}
