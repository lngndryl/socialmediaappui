import 'package:flutter/material.dart';

// Custom Facebook AppBar
class FacebookAppBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 1,
      title: Text(
        "Ryl world",
        style: TextStyle(
          color: Colors.lightBlue,
          fontWeight: FontWeight.bold,
          fontSize: 26,
        ),
      ),
      actions: [
        buildIcon(Icons.search),
        buildIcon(Icons.message),
      ],
    );
  }

  // Reusable circular icon
  Widget buildIcon(IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: CircleAvatar(
        backgroundColor: Colors.grey[200],
        child: Icon(icon, color: Colors.black),
      ),
    );
  }
}