import 'package:flutter/material.dart';
import '../widgets/app_bar_widget.dart';
import '../widgets/post_input_widget.dart';
import '../widgets/story_section.dart';
import '../widgets/post_card.dart';
import '../widgets/bottom_nav_widget.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: FacebookAppBar(),
      ),

      // ======= Use ListView for full scroll =======
      body: ListView(
        children: [
          // Post input at the top
          PostInputWidget(),

          Divider(thickness: 8),

          // Stories section
          StorySection(),

          Divider(thickness: 8),

          // Feed Posts
          PostCard(
            username: "Clav",
            userImage: "https://i.pravatar.cc/150?img=1",
            postText: "!",
            postImage: "https://picsum.photos/500/300",
          ),

          PostCard(
            username: "Princezs Leen",
            userImage: "https://i.pravatar.cc/150?img=5",
            postText: "Beautiful sunset 🌅",
            postImage: "https://picsum.photos/500/301",
          ),

          PostCard(
            username: "John loyd",
            userImage: "https://i.pravatar.cc/150?img=6",
            postText: "Flutter makes building UIs so easy!",
            postImage: "https://picsum.photos/500/302",
          ),

          PostCard(
            username: "Cyrus Cruz",
            userImage: "https://i.pravatar.cc/150?img=7",
            postText: "Check out my new profile pic!",
            postImage: "https://picsum.photos/500/303",
          ),
        ],
      ),

      bottomNavigationBar: BottomNavWidget(),
    );
  }
}