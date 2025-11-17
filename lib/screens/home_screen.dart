import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../widgets/post_widget.dart';
import '../widgets/story_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        // Stories Section
        SliverToBoxAdapter(
          child: Container(
            height: 110,
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemCount: PostModel.mockStories.length,
              itemBuilder: (context, index) {
                final story = PostModel.mockStories[index];
                return StoryWidget(
                  username: story['username'],
                  profileImage: story['profileImage'],
                  hasStory: story['hasStory'],
                );
              },
            ),
          ),
        ),
        
        // Divider
        SliverToBoxAdapter(
          child: Divider(
            height: 1,
            thickness: 0.5,
            color: Theme.of(context).dividerColor.withOpacity(0.2),
          ),
        ),
        
        // Posts Feed
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              final post = PostModel.mockPosts[index];
              return PostWidget(post: post);
            },
            childCount: PostModel.mockPosts.length,
          ),
        ),
      ],
    );
  }
}
