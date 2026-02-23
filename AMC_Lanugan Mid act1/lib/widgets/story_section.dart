import 'package:flutter/material.dart';
import 'story_card.dart';

// Stories horizontal list
class StorySection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          StoryCard(name: "Add Story", imageUrl: "https://picsum.photos/200/300"),
          StoryCard(name: "Clav", imageUrl: "https://picsum.photos/201/300"),
          StoryCard(name: "Princezs Leen", imageUrl: "https://picsum.photos/202/300"),
          StoryCard(name: "John loyd", imageUrl: "https://picsum.photos/203/300"),
        ],
      ),
    );
  }
}