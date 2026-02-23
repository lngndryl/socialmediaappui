import 'package:flutter/material.dart';

// Single Post Card
class PostCard extends StatelessWidget {
  final String username;
  final String userImage;
  final String postText;
  final String postImage;

  const PostCard({
    required this.username,
    required this.userImage,
    required this.postText,
    required this.postImage,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // User Info
          ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(userImage),
            ),
            title: Text(username),
            subtitle: Text("5h · Public"),
            trailing: Icon(Icons.more_horiz),
          ),

          // Post Text
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(postText),
          ),

          SizedBox(height: 10),

          // Post Image
          Image.network(postImage),

          SizedBox(height: 10),

          // Action buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              buildAction(Icons.thumb_up_alt_outlined, "Like"),
              buildAction(Icons.comment_outlined, "Comment"),
              buildAction(Icons.share_outlined, "Share"),
            ],
          ),

          SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget buildAction(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 20),
        SizedBox(width: 5),
        Text(text),
      ],
    );
  }
}