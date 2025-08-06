// call_popup.dart

// -----------------------------
//        Import Section
// -----------------------------

// This imports Flutter's material design library,
// which provides widgets like buttons, dialogs, icons, etc.
import 'package:flutter/material.dart';


// -----------------------------
//         Enum Section
// -----------------------------

// An 'enum' is like a list of fixed choices.
// Here, we define the two types of calls available: audio and video.
enum CallType { audio, video }


// -----------------------------
//      CallPopup Widget
// -----------------------------

// This is a custom dialog widget that appears when a call is initiated.
// It shows the call type (audio or video), the contact's name,
// and a button to hang up (close the dialog).

class CallPopup extends StatelessWidget {
  // The name of the contact you're calling (e.g., "Greg")
  final String contactName;

  // The type of call you're making: audio or video
  final CallType callType;

  // Constructor to create the CallPopup with required info
  const CallPopup({
    Key? key,                      // Key used internally by Flutter (optional)
    required this.contactName,    // This must be provided when using CallPopup
    required this.callType,       // This must also be provided
  }) : super(key: key);           // Calls the parent constructor with the key


  // -----------------------------
  //       Build Method
  // -----------------------------

  // The build method describes how the UI should look.
  @override
  Widget build(BuildContext context) {

    // Check if the call is an audio call
    final isAudio = callType == CallType.audio;

    // Based on the call type, choose the appropriate icon
    final icon = isAudio ? Icons.call : Icons.videocam;

    // Choose the appropriate text label based on the call type
    final callText = isAudio ? 'Audio Call' : 'Video Call';

    // Return a custom dialog box
    return Dialog(
      backgroundColor: Colors.white,  // Background color of the popup
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),  // Rounded corners
      ),
      insetPadding: const EdgeInsets.symmetric(
        horizontal: 40,
        vertical: 100,
      ), // How far the dialog stays from screen edges

      child: Padding(
        padding: const EdgeInsets.all(20), // Inner padding inside the dialog
        child: Column(
          mainAxisSize: MainAxisSize.min,  // Only take as much space as needed
          children: [

            // -----------------------------
            //        Call Icon
            // -----------------------------

            Icon(
              icon,                             // Icon based on call type
              color: Theme.of(context).primaryColor,  // Color based on app's theme
              size: 60,                         // Size of the icon
            ),

            const SizedBox(height: 12), // Empty space between icon and text

            // -----------------------------
            //      Call Description
            // -----------------------------

            Text(
              '$callText with',               // Shows "Audio Call with" or "Video Call with"
              style: const TextStyle(fontSize: 18),  // Font size of the text
            ),

            Text(
              contactName,                    // Displays the contact's name
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ), // Bigger and bold font for name
              textAlign: TextAlign.center,    // Centered text alignment
            ),

            const SizedBox(height: 30), // Empty space before the button


            // -----------------------------
            //       Hang Up Button
            // -----------------------------

            ElevatedButton.icon(
              icon: const Icon(Icons.call_end),    // Icon showing phone being hung up
              label: const Text('Hang Up'),        // Button label text

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,  // Red button to signal end of call
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 12,
                ), // Padding inside the button
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ), // Rounded button edges
              ),

              onPressed: () => Navigator.of(context).pop(),
              // When button is pressed, the dialog is closed (hangs up)
            ),
          ],
        ),
      ),
    );
  }
}

// -----------------------------
//       End of CallPopup
// -----------------------------
