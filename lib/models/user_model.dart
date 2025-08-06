// user_model.dart

// -----------------------------
//         User Class
// -----------------------------

// This class defines the structure of a user in the app
class User {
  final int id;            // A unique number to identify the user (like a user ID)
  final String name;       // The name of the user shown in the app
  final String imageUrl;   // The location (path) of the user's profile picture image

  // Constructor to create a new User object with required information
  const User({
    required this.id,         // This value must be provided when creating a User
    required this.name,       // This value must be provided when creating a User
    required this.imageUrl,   // This value must be provided when creating a User
  });
}

// -----------------------------
//       End of User Class
// -----------------------------
