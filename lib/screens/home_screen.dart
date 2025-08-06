// home_screen.dart

// -----------------------------
//        Import Section
// -----------------------------

// Flutter's built-in material design components
import 'package:flutter/material.dart';

// Importing custom widgets used in this screen
import '../widgets/favorite_contacts.dart';
import '../widgets/group_selector.dart';
import '../widgets/message_list.dart';
import '../widgets/online_users.dart';
import '../widgets/menu_drawer.dart';


// -----------------------------
//        HomeScreen Widget
// -----------------------------

// Main screen of the app showing chats, groups, favorites, etc.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}


// -----------------------------
//       _HomeScreenState
// -----------------------------

// This class holds the logic and UI for the HomeScreen
class _HomeScreenState extends State<HomeScreen> {

  // Keeps track of which group tab is selected
  int _selectedGroup = 0;

  // Tracks whether the search bar is active or not
  bool _isSearching = false;

  // Controller to manage input in the search bar
  final TextEditingController _searchController = TextEditingController();

  // Clean up the controller when the screen is destroyed
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Activates the search bar
  void _startSearch() => setState(() => _isSearching = true);

  // Deactivates search and clears the input
  void _stopSearch() {
    setState(() {
      _isSearching = false;
      _searchController.clear();
    });
  }

  // -----------------------------
  //         Build Method
  // -----------------------------

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context); // Access theme styles

    return Scaffold( // Scaffold starts - base layout for screen

      backgroundColor: theme.primaryColor,

      drawer: const MenuDrawer(), // Drawer starts - shows when menu is opened

      appBar: AppBar( // AppBar starts - top bar of the screen
        centerTitle: true, // Center the title text
        elevation: 0,      // No shadow
        leading: Builder( // Builder starts - used to show menu button
          builder: (context) => IconButton( // IconButton starts - hamburger icon
            icon: const Icon(Icons.menu),
            iconSize: 30,
            onPressed: () => Scaffold.of(context).openDrawer(), // Opens drawer
          ), // IconButton ends
        ), // Builder ends

        // Title area of AppBar switches between "Chats" and search field
        title: AnimatedSwitcher( // AnimatedSwitcher starts - smooth transition between title/search
          duration: const Duration(milliseconds: 350),
          child: _isSearching
              ? TextField( // TextField starts - search input
            key: const ValueKey('search_field'),
            controller: _searchController,
            autofocus: true,
            decoration: InputDecoration(
              hintText: 'Search chats...',
              hintStyle: TextStyle(
                color: theme.colorScheme.onPrimary.withOpacity(0.6),
              ),
              border: InputBorder.none,
              filled: true,
              fillColor: theme.colorScheme.primary.withOpacity(0.1),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 8,
                horizontal: 16,
              ),
              prefixIcon: Icon(
                Icons.search,
                color: theme.colorScheme.onPrimary.withOpacity(0.7),
              ),
              suffixIcon: IconButton(
                icon: Icon(
                  Icons.close,
                  color: theme.colorScheme.onPrimary.withOpacity(0.7),
                ),
                onPressed: _stopSearch,
              ),
            ),
            style: TextStyle(color: theme.colorScheme.onPrimary),
            onSubmitted: (value) => print('Search query: $value'),
          ) // TextField ends
              : Text( // Text widget starts - App title
            'Chats',
            key: const ValueKey('appbar_title'),
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ), // Text widget ends
        ), // AnimatedSwitcher ends

        actions: [ // AppBar action icons (right side)
          if (!_isSearching)
            IconButton( // IconButton starts - Search icon
              icon: const Icon(Icons.search),
              iconSize: 30,
              onPressed: _startSearch,
            ), // IconButton ends
        ],
      ), // AppBar ends

      body: Column( // Column starts - holds the group selector and chat content
        children: [

          // -----------------------------
          //     Group Selector Widget
          // -----------------------------

          GroupSelector( // GroupSelector starts - tabs like "Messages", "Online", etc.
            groups: const [
              'Messages',
              'Online',
              'Groups',
              'Requests',
              'Family',
              'Team'
            ],
            onGroupSelected: (index) {
              setState(() => _selectedGroup = index); // Updates selected tab
            },
          ), // GroupSelector ends

          // -----------------------------
          //     Main Chat Display Area
          // -----------------------------

          Expanded( // Expanded starts - fills rest of screen below tabs
            child: Container( // Container starts - outer background for content
              color: theme.colorScheme.surface,

              child: Column( // Column starts - contains favorites + messages
                children: [

                  // -----------------------------
                  //     Favorite Contacts
                  // -----------------------------

                  Container( // Container starts - favorite contacts bar
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(34),
                        topRight: Radius.circular(34),
                      ),
                    ),
                    child: const FavoriteContacts(), // Shows favorite users
                  ), // Container ends

                  // -----------------------------
                  //     Chat Body Area
                  // -----------------------------

                  Expanded( // Expanded starts - area where messages or content are shown
                    child: Container( // Container starts - message content box
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(34),
                          topRight: Radius.circular(34),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 12,
                            offset: const Offset(0, -6),
                          ),
                        ],
                      ),

                      child: Center( // Center starts - center the content inside
                        child: _selectedGroup == 0
                            ? const MessageList()       // Show messages if "Messages" is selected
                            : _selectedGroup == 1
                            ? const OnlineUsers()   // Show online users if "Online" is selected
                            : _buildGroupContent(_selectedGroup), // For other tabs
                      ), // Center ends
                    ), // Container ends (message content box)
                  ), // Expanded ends (chat area)

                ],
              ), // Column ends (favorites + chat area)
            ), // Container ends (full screen container)
          ), // Expanded ends
        ],
      ), // Column ends
    ); // Scaffold ends
  }


  // -----------------------------
  //     _buildGroupContent Method
  // -----------------------------

  // Returns a placeholder UI for tabs other than "Messages" and "Online"
  Widget _buildGroupContent(int index) {
    final theme = Theme.of(context);

    // Names for each tab group
    final List<String> groupNames = [
      'Messages',
      'Online Users',
      'Group Chats',
      'Chat Requests',
      'Family Group',
      'Team Board'
    ];

    return Container( // Container starts - holds placeholder content
      key: ValueKey(index),
      child: Column( // Column starts - vertically centers content
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon( // Icon starts - icon representing the tab
            _getGroupIcon(index),
            size: 46,
            color: theme.primaryColor.withOpacity(0.75),
          ), // Icon ends

          const SizedBox(height: 12), // Spacer

          Text( // Text starts - group title
            'Welcome to ${groupNames[index]}',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface.withOpacity(0.8),
            ),
            textAlign: TextAlign.center,
          ), // Text ends

          const SizedBox(height: 4), // Spacer

          Text( // Text starts - description
            'Here you’ll see relevant conversations.',
            style: TextStyle(
              fontSize: 15,
              color: theme.colorScheme.onSurface.withOpacity(0.6),
            ),
          ), // Text ends
        ],
      ), // Column ends
    ); // Container ends
  }


  // -----------------------------
  //     _getGroupIcon Method
  // -----------------------------

  // Returns a unique icon for each group tab
  IconData _getGroupIcon(int index) {
    switch (index) {
      case 0:
        return Icons.message_rounded;
      case 1:
        return Icons.people_alt_rounded;
      case 2:
        return Icons.group_work_rounded;
      case 3:
        return Icons.mark_email_unread_rounded;
      case 4:
        return Icons.family_restroom;
      case 5:
        return Icons.dashboard_customize_rounded;
      default:
        return Icons.chat;
    }
  }

} // _HomeScreenState ends
