// chat_screen.dart

// -----------------------------
//        Import Section
// -----------------------------

// Flutter's material design library provides UI components like buttons, text fields, icons, etc.
import 'package:flutter/material.dart';


// -----------------------------
//        ChatScreen Widget
// -----------------------------

// This screen shows the conversation between the user and someone else.
class ChatScreen extends StatefulWidget {
  final String userName;       // The name of the person you're chatting with
  final String userAvatar;     // The URL of the user's profile picture

  // Constructor to create ChatScreen with a user name and avatar
  const ChatScreen({
    Key? key,
    required this.userName,
    required this.userAvatar,
  }) : super(key: key);

  // Create the mutable state for this screen
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}


// -----------------------------
//     _ChatScreenState Class
// -----------------------------

// This is where we manage what's happening on the chat screen (sending messages, updating UI)
class _ChatScreenState extends State<ChatScreen> {

  // This controller handles the text inside the message input field
  final TextEditingController _controller = TextEditingController();

  // This is a temporary list of messages used for demo purposes (fake conversation)
  final List<Map<String, String>> _messages = [
    {'sender': 'them', 'message': 'Hey! How are you?', 'time': '10:00 AM'},
    {'sender': 'me', 'message': 'I am good, thanks! What about you?', 'time': '10:01 AM'},
    {'sender': 'them', 'message': 'Just working on the project.', 'time': '10:02 AM'},
    {'sender': 'me', 'message': 'Sounds great! Need help?', 'time': '10:03 AM'},
    // Add more dummy messages here as needed
  ];

  // This runs when the screen is about to close to clean up resources
  @override
  void dispose() {
    _controller.dispose();  // Dispose of the controller to avoid memory leaks
    super.dispose();
  }

  // This method sends a new message and adds it to the chat
  void _sendMessage() {
    final text = _controller.text.trim();  // Remove extra spaces from input
    if (text.isEmpty) return;              // If message is empty, do nothing

    setState(() {
      _messages.add({
        'sender': 'me',
        'message': text,
        'time': 'Now'
      }); // Add message to the list
      _controller.clear(); // Clear the input field after sending
    });
  }

  // -----------------------------
  //         Build Method
  // -----------------------------

  // This builds the UI for the chat screen
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);  // Access current app theme (for colors, styles, etc.)

    return Scaffold( // Scaffold starts
      appBar: AppBar( // AppBar starts
        title: Row( // Row starts (for avatar + name in title)
          children: [
            // CircleAvatar shows the user's profile picture
            CircleAvatar( // CircleAvatar starts
              backgroundImage: NetworkImage(widget.userAvatar), // User's picture from network
              radius: 20,
            ), // CircleAvatar ends

            const SizedBox(width: 10), // Small space between avatar and name

            Text(widget.userName), // Display the contact's name
          ],
        ), // Row ends
      ), // AppBar ends

      body: Column( // Column starts (to hold chat and input bar)
        children: [

          // -----------------------------
          //       Messages List
          // -----------------------------

          Expanded( // Expanded starts (makes message list take all space above input)
            child: ListView.builder( // ListView.builder starts
              reverse: true, // Shows latest message at the bottom
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              itemCount: _messages.length, // Number of messages to display

              itemBuilder: (context, index) {
                // Get the current message in reverse order
                final msg = _messages[_messages.length - 1 - index];
                final isMe = msg['sender'] == 'me'; // Check if the message is from "me"

                return Align( // Align starts (aligns message left or right)
                  alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,

                  child: Container( // Container starts (holds each message bubble)
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.7, // Max width of message
                    ),
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration( // BoxDecoration starts
                      color: isMe ? theme.primaryColor : Colors.grey[200], // Different colors for sender
                      borderRadius: BorderRadius.only( // Rounded edges on bubble
                        topLeft: const Radius.circular(16),
                        topRight: const Radius.circular(16),
                        bottomLeft: Radius.circular(isMe ? 16 : 0),
                        bottomRight: Radius.circular(isMe ? 0 : 16),
                      ),
                    ), // BoxDecoration ends

                    child: Column( // Column starts (holds message + time)
                      crossAxisAlignment: CrossAxisAlignment.end,

                      children: [
                        Text( // Text starts (message content)
                          msg['message']!,
                          style: TextStyle(
                            color: isMe ? Colors.white : Colors.black87, // Text color based on sender
                            fontSize: 16,
                          ),
                        ), // Text ends

                        const SizedBox(height: 4), // Small space between message and time

                        Text( // Text starts (message time)
                          msg['time']!,
                          style: TextStyle(
                            color: isMe ? Colors.white70 : Colors.black54, // Lighter text color for time
                            fontSize: 10,
                          ),
                        ), // Text ends
                      ],
                    ), // Column ends
                  ), // Container ends
                ); // Align ends
              },
            ), // ListView.builder ends
          ), // Expanded ends


          // -----------------------------
          //       Message Input Bar
          // -----------------------------

          Container( // Container starts (holds input bar at bottom)
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            decoration: BoxDecoration(
              color: theme.scaffoldBackgroundColor, // Match background color to theme
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, -1),
                ),
              ], // Light shadow above input bar
            ),

            child: SafeArea( // SafeArea starts (avoids notches and system UI overlap)
              top: false,
              child: Row( // Row starts (icons + text input + mic button)
                children: [

                  // Emoji button
                  IconButton( // IconButton starts
                    icon: const Icon(Icons.emoji_emotions_outlined, color: Colors.grey),
                    onPressed: () {
                      // TODO: Open emoji picker
                    },
                  ), // IconButton ends

                  // Attachment button
                  IconButton(
                    icon: const Icon(Icons.attach_file, color: Colors.grey),
                    onPressed: () {
                      // TODO: Attach file
                    },
                  ),

                  // Camera button
                  IconButton(
                    icon: const Icon(Icons.camera_alt_outlined, color: Colors.grey),
                    onPressed: () {
                      // TODO: Open camera
                    },
                  ),

                  // Message typing field
                  Expanded( // Expanded starts (text field takes remaining space)
                    child: TextField( // TextField starts
                      controller: _controller, // Connect input to controller
                      decoration: const InputDecoration(
                        hintText: 'Type a message',
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 10),
                      ),
                      textCapitalization: TextCapitalization.sentences, // Auto capitalizes sentences
                      onSubmitted: (_) => _sendMessage(), // Send message on Enter
                    ), // TextField ends
                  ), // Expanded ends

                  // Microphone button for voice messages
                  Container( // Container starts (wraps mic button)
                    margin: const EdgeInsets.only(left: 6),
                    decoration: BoxDecoration(
                      color: theme.primaryColor, // Use primary theme color
                      shape: BoxShape.circle,    // Make it round
                    ),
                    child: IconButton( // IconButton starts
                      icon: const Icon(Icons.mic, color: Colors.white),
                      onPressed: () {
                        // TODO: Start voice recording
                      },
                    ), // IconButton ends
                  ), // Container ends

                ],
              ), // Row ends
            ), // SafeArea ends
          ), // Container ends (input bar)

        ],
      ), // Column ends
    ); // Scaffold ends
  }
}
