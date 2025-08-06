// message_model.dart

// -----------------------------
//         Import Section
// -----------------------------

// Importing the User model so we can use the 'User' class inside this file
import 'package:chat_app2/models/user_model.dart';


// -----------------------------
//        Message Class
// -----------------------------

// A blueprint for a single message in a chat
class Message {
  final User sender;       // The person who sent the message
  final String time;       // The time the message was sent (represented as text; usually it's DateTime)
  final String text;       // The actual content/text of the message
  final bool isLiked;      // A flag to show if the message was liked by someone
  final bool unread;       // A flag to indicate if the message has not been read yet

  // Constructor to create a message with all required fields
  const Message({
    required this.sender,
    required this.time,
    required this.text,
    required this.isLiked,
    required this.unread,
  });
}


// -----------------------------
//       Dummy User Data
// -----------------------------

// These are sample users used to simulate real users in the app
const User currentUser = User(
  id: 0,                                // Unique identifier for the user
  name: 'Current User',                // Display name of the user
  imageUrl: 'assets/images/current_user.jpg',  // Path to the user's profile picture
);

const User greg = User(
  id: 1,
  name: 'Greg',
  imageUrl: 'assets/images/greg.jpg',
);

const User john = User(
  id: 2,
  name: 'John',
  imageUrl: 'assets/images/john.jpg',
);

const User alivia = User(
  id: 3,
  name: 'Alivia',
  imageUrl: 'assets/images/alivia.jpg',
);

const User steven = User(
  id: 4,
  name: 'Steven',
  imageUrl: 'assets/images/steven.jpg',
);

const User sam = User(
  id: 5,
  name: 'Sam',
  imageUrl: 'assets/images/sam.jpg',
);

const User james = User(
  id: 6,
  name: 'James',
  imageUrl: 'assets/images/james.jpg',
);


// -----------------------------
//    Dummy Favorite Contacts
// -----------------------------

// A list of users that are marked as favorite contacts in the app
const List<User> favorites = [
  sam,
  steven,
  alivia,
  john,
  greg,
];


// -----------------------------
//         Dummy Chats
// -----------------------------

// A list of sample messages (chats) to show in the UI
List<Message> chats = [
  Message(
    sender: james,                    // The sender of this message
    time: '5:30 PM',                  // The time message was sent
    text: 'Hey, how are you?',       // Content of the message
    isLiked: false,                  // Message is not liked
    unread: true,                    // Message has not been read yet
  ),
  Message(
    sender: sam,
    time: '4:30 PM',
    text: 'Let’s catch up later!',
    isLiked: true,                   // This message has been liked
    unread: false,                   // This message has already been read
  ),
  // Add more messages here if needed
];
