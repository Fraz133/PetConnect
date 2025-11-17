import 'package:flutter/material.dart';

class StoryWidget extends StatelessWidget {
  final String username;
  final String profileImage;
  final bool hasStory;

  const StoryWidget({
    Key? key,
    required this.username,
    required this.profileImage,
    this.hasStory = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: hasStory
                  ? LinearGradient(
                      colors: [
                        Theme.of(context).primaryColor,
                        Theme.of(context).primaryColor.withOpacity(0.6),
                      ],
                    )
                  : null,
              border: !hasStory
                  ? Border.all(
                      color: Theme.of(context).dividerColor.withOpacity(0.3),
                      width: 1.5,
                    )
                  : null,
            ),
            padding: const EdgeInsets.all(2.5),
            child: CircleAvatar(
              radius: 30,
              backgroundImage: NetworkImage(profileImage),
            ),
          ),
          const SizedBox(height: 6),
          SizedBox(
            width: 68,
            child: Text(
              username,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
