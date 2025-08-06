import 'package:flutter/material.dart';

/// OnlineUsers Widget starts here
/// This widget displays a scrollable list of users who are currently online or recently active
class OnlineUsers extends StatelessWidget {
  const OnlineUsers({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    /// List of online user data starts here
    /// Each user is represented by a map containing their name, status, last active time, and avatar URL
    final onlineUsers = [
      {
        'name': 'Emma Watson',
        'status': 'Online now',
        'time': '2m ago',
        'avatar': 'https://i.pravatar.cc/150?img=10',
      },
      {
        'name': 'Liam Brown',
        'status': 'Available',
        'time': '5m ago',
        'avatar': 'https://i.pravatar.cc/150?img=33',
      },
      {
        'name': 'Olivia Davis',
        'status': 'Online',
        'time': '10m ago',
        'avatar': 'https://i.pravatar.cc/150?img=44',
      },
      {
        'name': 'Noah Wilson',
        'status': 'Online now',
        'time': '15m ago',
        'avatar': 'https://i.pravatar.cc/150?img=23',
      },
      {
        'name': 'Sophia Lee',
        'status': 'Active recently',
        'time': '18m ago',
        'avatar': 'https://i.pravatar.cc/150?img=15',
      },
      {
        'name': 'James Hall',
        'status': 'Available',
        'time': '20m ago',
        'avatar': 'https://i.pravatar.cc/150?img=49',
      },
      {
        'name': 'Isabella King',
        'status': 'Online now',
        'time': '22m ago',
        'avatar': 'https://i.pravatar.cc/150?img=28',
      },
      {
        'name': 'Lucas Scott',
        'status': 'Recently active',
        'time': '24m ago',
        'avatar': 'https://i.pravatar.cc/150?img=21',
      },
      {
        'name': 'Mia Martinez',
        'status': 'Online',
        'time': '26m ago',
        'avatar': 'https://i.pravatar.cc/150?img=38',
      },
      {
        'name': 'Benjamin Taylor',
        'status': 'Just online',
        'time': '28m ago',
        'avatar': 'https://i.pravatar.cc/150?img=20',
      },
      {
        'name': 'Charlotte Moore',
        'status': 'Available',
        'time': '30m ago',
        'avatar': 'https://i.pravatar.cc/150?img=8',
      },
      {
        'name': 'Henry Anderson',
        'status': 'Online now',
        'time': '35m ago',
        'avatar': 'https://i.pravatar.cc/150?img=7',
      },
      {
        'name': 'Amelia Thomas',
        'status': 'Recently active',
        'time': '38m ago',
        'avatar': 'https://i.pravatar.cc/150?img=6',
      },
      {
        'name': 'Elijah White',
        'status': 'Just now',
        'time': '40m ago',
        'avatar': 'https://i.pravatar.cc/150?img=5',
      },
      {
        'name': 'Ava Harris',
        'status': 'Online',
        'time': '42m ago',
        'avatar': 'https://i.pravatar.cc/150?img=4',
      },
    ];
    /// List of online user data ends here

    /// ScrollConfiguration widget starts here
    /// Customizes the scrolling behavior of the ListView to allow overscroll effect
    return ScrollConfiguration(
      behavior: const ScrollBehavior().copyWith(overscroll: true),

      /// ListView.separated widget starts here
      /// Displays the list of online users with separators between items
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),  // Adds bouncing physics effect on scroll (like iOS)

        itemCount: onlineUsers.length,            // Number of items in the list

        /// SeparatorBuilder starts here
        /// Adds a horizontal divider between each list item, with indentation to align with avatars
        separatorBuilder: (_, __) => const Divider(indent: 70),

        /// ItemBuilder starts here
        /// Builds each individual ListTile widget for a user
        itemBuilder: (context, index) {
          final user = onlineUsers[index];         // Get current user data at index

          /// ListTile widget starts here
          /// Displays avatar, name, status, and last active time of a user in a row format
          return ListTile(

            /// Leading widget: CircleAvatar starts here
            /// Shows the user's avatar picture in a circle with radius 26
            leading: CircleAvatar(
              radius: 26,
              backgroundImage: NetworkImage(user['avatar']!),
            ),
            /// Leading widget ends here

            /// Title widget: Text starts here
            /// Shows user's name with bold styling
            title: Text(
              user['name']!,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            /// Title widget ends here

            /// Subtitle widget: Text starts here
            /// Shows user's current status or availability below the name
            subtitle: Text(user['status']!),
            /// Subtitle widget ends here

            /// Trailing widget: Text starts here
            /// Shows last active time aligned to the right, styled with grey color and smaller font
            trailing: Text(
              user['time']!,
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
            ),
            /// Trailing widget ends here

            /// onTap callback starts here
            /// When a user taps on this list item, show a small pop-up message at bottom of screen
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Chatting with ${user['name']}')),
              );
            },
            /// onTap callback ends here

          );
          /// ListTile widget ends here
        },
        /// ItemBuilder ends here
      ),
      /// ListView.separated widget ends here
    );
    /// ScrollConfiguration widget ends here
  }
}
/// OnlineUsers Widget ends here
