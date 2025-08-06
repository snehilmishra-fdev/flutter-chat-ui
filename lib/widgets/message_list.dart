import 'package:flutter/material.dart';

/// MessageList widget starts here
/// Shows a scrollable list of messages with user info and previews
class MessageList extends StatelessWidget {

  /// Constructor for MessageList widget
  const MessageList({Key? key}) : super(key: key);

  /// Build method describing the UI for message list
  @override
  Widget build(BuildContext context) {

    /// List of dummy message data with name, message, time, and avatar url
    final messages = [
      {
        'name': 'Alice Johnson',
        'message': 'Hey, how are you doing?',
        'time': '3:42 PM',
        'avatar': 'https://i.pravatar.cc/150?img=12',
      },
      {
        'name': 'Bob Smith',
        'message': 'Let’s catch up tomorrow!',
        'time': '2:17 PM',
        'avatar': 'https://i.pravatar.cc/150?img=5',
      },
      {
        'name': 'Clara King',
        'message': 'Sent the files via email.',
        'time': '1:01 PM',
        'avatar': 'https://i.pravatar.cc/150?img=30',
      },
      {
        'name': 'Daniel Green',
        'message': 'Can you join the meeting?',
        'time': '11:42 AM',
        'avatar': 'https://i.pravatar.cc/150?img=44',
      },
      {
        'name': 'Emily Carter',
        'message': 'Let’s meet at 5 PM.',
        'time': '10:22 AM',
        'avatar': 'https://i.pravatar.cc/150?img=1',
      },
      {
        'name': 'Frank Lee',
        'message': 'Working on the design now.',
        'time': '9:00 AM',
        'avatar': 'https://i.pravatar.cc/150?img=23',
      },
      {
        'name': 'Grace Wilson',
        'message': 'Thanks for your help!',
        'time': 'Yesterday',
        'avatar': 'https://i.pravatar.cc/150?img=11',
      },
      {
        'name': 'Harry Ford',
        'message': 'Need to reschedule.',
        'time': 'Yesterday',
        'avatar': 'https://i.pravatar.cc/150?img=9',
      },
      {
        'name': 'Isla Martin',
        'message': 'Got it, thanks!',
        'time': '2 days ago',
        'avatar': 'https://i.pravatar.cc/150?img=31',
      },
      {
        'name': 'Jake Evans',
        'message': 'Check this out!',
        'time': '2 days ago',
        'avatar': 'https://i.pravatar.cc/150?img=10',
      },
      {
        'name': 'Kylie Ray',
        'message': 'See you soon!',
        'time': '2 days ago',
        'avatar': 'https://i.pravatar.cc/150?img=7',
      },
      {
        'name': 'Liam Park',
        'message': 'Let’s collaborate!',
        'time': '3 days ago',
        'avatar': 'https://i.pravatar.cc/150?img=17',
      },
      {
        'name': 'Mia Bell',
        'message': 'Almost done!',
        'time': '3 days ago',
        'avatar': 'https://i.pravatar.cc/150?img=19',
      },
      {
        'name': 'Noah Cruz',
        'message': 'I’m in a meeting.',
        'time': '4 days ago',
        'avatar': 'https://i.pravatar.cc/150?img=13',
      },
      {
        'name': 'Olivia Hunt',
        'message': 'Let’s talk soon.',
        'time': '4 days ago',
        'avatar': 'https://i.pravatar.cc/150?img=6',
      },
      {
        'name': 'Peter Yang',
        'message': 'Update received.',
        'time': '4 days ago',
        'avatar': 'https://i.pravatar.cc/150?img=16',
      },
      {
        'name': 'Quincy Allen',
        'message': 'Nice work!',
        'time': '5 days ago',
        'avatar': 'https://i.pravatar.cc/150?img=4',
      },
      {
        'name': 'Rachel Kim',
        'message': 'On my way.',
        'time': '5 days ago',
        'avatar': 'https://i.pravatar.cc/150?img=8',
      },
      {
        'name': 'Steve Blake',
        'message': 'Can we postpone?',
        'time': '6 days ago',
        'avatar': 'https://i.pravatar.cc/150?img=20',
      },
      {
        'name': 'Tina Moon',
        'message': 'Catch up soon!',
        'time': '1 week ago',
        'avatar': 'https://i.pravatar.cc/150?img=3',
      },
    ];

    /// ScrollConfiguration widget modifies scroll behavior of child widgets
    return ScrollConfiguration(

      /// Copy default ScrollBehavior but allow overscroll glow
      behavior: const ScrollBehavior().copyWith(overscroll: true),

      /// ListView.separated to display scrollable list with separators between items
      child: ListView.separated(

        /// Bouncing physics gives iOS style bounce effect on scroll edges
        physics: const BouncingScrollPhysics(),

        /// Number of items in the list equal to length of messages list
        itemCount: messages.length,

        /// Separator between items is a Divider with indent to align with avatar
        separatorBuilder: (_, __) => const Divider(indent: 70),

        /// Item builder builds each list item (message tile)
        itemBuilder: (context, index) {
          final msg = messages[index]; // Get message data at current index

          /// ListTile is a standard UI component with leading icon, title, subtitle, and trailing widget
          return ListTile(

            /// CircleAvatar shows user's profile picture with radius 26 pixels
            leading: CircleAvatar(
              backgroundImage: NetworkImage(msg['avatar']!),
              radius: 26,
            ),

            /// Title shows the sender's name in semi-bold font weight
            title: Text(
              msg['name']!,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),

            /// Subtitle shows the preview of the message text
            subtitle: Text(msg['message']!),

            /// Trailing widget shows the time the message was sent, styled smaller and grey
            trailing: Text(
              msg['time']!,
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
            ),

            /// On tap, navigate to ChatScreen for this user passing their name and avatar
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ChatScreen(
                    name: msg['name']!,
                    avatar: msg['avatar']!,
                  ),
                ),
              );
            },
          ); // ListTile ends here
        },
      ), // ListView.separated ends here
    ); // ScrollConfiguration ends here
  }
} // MessageList widget ends here


/// ChatScreen widget starts here
/// Displays a chat conversation screen with user info and chat bubbles
class ChatScreen extends StatelessWidget {

  /// User's name and avatar passed to this screen
  final String name;
  final String avatar;

  /// Constructor for ChatScreen requires name and avatar
  const ChatScreen({
    Key? key,
    required this.name,
    required this.avatar,
  }) : super(key: key);

  /// Build method describing the UI for the chat screen
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    /// Scaffold provides basic visual layout structure with AppBar and body
    return Scaffold(

      /// AppBar with user's avatar and name in title area
      appBar: AppBar(
        title: Row(
          children: [

            /// CircleAvatar shows user profile picture in app bar
            CircleAvatar(
              backgroundImage: NetworkImage(avatar),
            ),

            /// Small spacing between avatar and name
            const SizedBox(width: 8),

            /// Display user name
            Text(name),
          ],
        ),
      ), // AppBar ends here

      /// Body contains chat messages over a background image
      body: Container(

        /// Decoration adds background image behind chat messages
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/chat_background.png'),
            fit: BoxFit.cover,
          ),
        ),

        /// ListView to display a scrollable list of chat bubbles with padding
        child: ListView(
          padding: const EdgeInsets.all(16),

          /// Hardcoded chat bubbles for demo conversation
          children: const [

            /// Left aligned chat bubble from the other user
            Align(
              alignment: Alignment.centerLeft,
              child: ChatBubble(text: "Hi there!", isSender: false),
            ),

            /// Right aligned chat bubble from current user
            Align(
              alignment: Alignment.centerRight,
              child: ChatBubble(text: "Hey! How are you?", isSender: true),
            ),

            /// Left aligned chat bubble from other user
            Align(
              alignment: Alignment.centerLeft,
              child: ChatBubble(text: "Doing great! You?", isSender: false),
            ),
          ],
        ), // ListView ends here
      ), // Container ends here
    ); // Scaffold ends here
  }
} // ChatScreen widget ends here


/// ChatBubble widget starts here
/// Custom widget to display a message bubble aligned left or right
class ChatBubble extends StatelessWidget {

  /// Message text and boolean to indicate if sender or receiver
  final String text;
  final bool isSender;

  /// Constructor for ChatBubble
  const ChatBubble({super.key, required this.text, required this.isSender});

  /// Build method describing the chat bubble UI
  @override
  Widget build(BuildContext context) {

    /// Container to wrap message text with padding and background color
    return Container(

      /// Margin adds vertical spacing between bubbles
      margin: const EdgeInsets.symmetric(vertical: 6),

      /// Padding inside the bubble around the text
      padding: const EdgeInsets.all(12),

      /// Decoration adds background color and rounded corners
      decoration: BoxDecoration(

        /// Light blue for sender, light grey for receiver bubble
        color: isSender ? Colors.blue[100] : Colors.grey[200],

        /// Rounded corners with radius 12 pixels for smooth bubble shape
        borderRadius: BorderRadius.circular(12),
      ),

      /// Text widget displaying the message text
      child: Text(text),
    ); // Container ends here
  }
} // ChatBubble widget ends here
