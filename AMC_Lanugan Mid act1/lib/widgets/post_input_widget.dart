import 'package:flutter/material.dart';

// Post input section
class PostInputWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      color: Colors.white,
      child: Column(
        children: [

          // Profile and text input row
          Row(
            children: [
              CircleAvatar(
                backgroundImage:
                NetworkImage("https://i.pravatar.cc/150?img=3"),
              ),
              SizedBox(width: 10),
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: 15, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: Colors.grey),
                  ),
                  child: Text("What's on your mind?"),
                ),
              ),
            ],
          ),

          SizedBox(height: 10),

          // Action buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              buildOption(Icons.videocam, "Live", Colors.red),
              buildOption(Icons.photo, "Photo", Colors.green),
              buildOption(Icons.video_call, "Room", Colors.purple),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildOption(IconData icon, String text, Color color) {
    return Row(
      children: [
        Icon(icon, color: color),
        SizedBox(width: 5),
        Text(text),
      ],
    );
  }
}