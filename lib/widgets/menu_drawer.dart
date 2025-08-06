import 'package:flutter/material.dart';

/// MenuDrawer widget starts here
/// A side drawer menu with profile info, menu options, and logout button
class MenuDrawer extends StatelessWidget {

  /// Constructor for MenuDrawer widget
  const MenuDrawer({Key? key}) : super(key: key);

  /// Build method describes the UI for this drawer widget
  @override
  Widget build(BuildContext context) {

    /// Drawer widget provides a material design panel that slides in from the side
    return Drawer(

      /// Elevation controls the shadow depth of the drawer
      elevation: 20,

      /// SafeArea avoids system UI intrusions like notches, status bar, etc.
      child: SafeArea(

        /// Column to arrange all drawer contents vertically
        child: Column(
          children: [

            /// Spacing at the top of drawer for breathing room
            const SizedBox(height: 40),

            /// Profile section starts here (Column)
            Column(
              children: const [

                /// Circular profile image avatar with radius 50 pixels
                CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=56'),
                ),

                /// Space between avatar and name
                SizedBox(height: 16),

                /// User name text in bold, large font
                Text(
                  'Snehil Mishra',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                /// Space between name and job title
                SizedBox(height: 8),

                /// Job title text in smaller grey font
                Text(
                  'Flutter Developer',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
              ],
            ), // Profile section ends here (Column)

            /// Space between profile and menu options
            const SizedBox(height: 32),

            /// Divider line to separate profile from menu items
            const Divider(),

            /// Menu options section starts here (List of menu items)
            _buildMenuItem(
              context,
              icon: Icons.person_outline,
              label: 'Profile',
              onTap: () {}, // TODO: Add navigation logic here
            ),
            _buildMenuItem(
              context,
              icon: Icons.settings_outlined,
              label: 'Settings',
              onTap: () {},
            ),
            _buildMenuItem(
              context,
              icon: Icons.notifications_none,
              label: 'Notifications',
              onTap: () {},
            ),
            _buildMenuItem(
              context,
              icon: Icons.privacy_tip_outlined,
              label: 'Privacy & Security',
              onTap: () {},
            ),
            _buildMenuItem(
              context,
              icon: Icons.help_outline,
              label: 'Help & Support',
              onTap: () {},
            ),
            _buildMenuItem(
              context,
              icon: Icons.flag_outlined,
              label: 'Report a Problem',
              onTap: () {},
            ),
            /// Menu options section ends here

            /// Spacer pushes following widgets (logout) to bottom
            const Spacer(),

            /// Divider line to separate menu options from logout
            const Divider(),

            /// Logout button section starts here (ListTile)
            ListTile(

              /// Leading icon in red for logout
              leading: const Icon(Icons.logout, color: Colors.redAccent),

              /// Logout text styled in red and bold
              title: const Text(
                'Logout',
                style: TextStyle(
                  color: Colors.redAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),

              /// On tap, close drawer and show a snackbar notification
              onTap: () {
                Navigator.pop(context); // Closes the drawer
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Logged out')),
                );
                // TODO: Add logout logic here
              },
            ), // Logout button ends here (ListTile)
          ],
        ), // Column ends here (main drawer content)
      ), // SafeArea ends here
    ); // Drawer ends here
  }

  /// Helper method to build each menu item starts here
  Widget _buildMenuItem(
      BuildContext context, {
        required IconData icon, // Icon displayed on the left
        required String label,  // Text label of menu item
        required VoidCallback onTap, // Callback when tapped
      }) {

    /// ListTile provides a standard menu item style with icon and text
    return ListTile(

      /// Leading icon with dark color
      leading: Icon(icon, color: Colors.black87),

      /// Title text with font size 16
      title: Text(
        label,
        style: const TextStyle(fontSize: 16),
      ),

      /// On tap action
      onTap: onTap,
    );
  }
/// Helper method to build each menu item ends here
}
/// MenuDrawer widget ends here
