import 'package:flutter/material.dart';

class StoryModel {
  final String id;
  final String username;
  final String profileImagePath;
  final String storyImagePath;
  final DateTime timestamp;
  final bool isViewed;

  StoryModel({
    required this.id,
    required this.username,
    required this.profileImagePath,
    required this.storyImagePath,
    required this.timestamp,
    required this.isViewed,
  });

  String get timeAge {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }
}

class FriendsPage extends StatefulWidget {
  const FriendsPage({super.key});

  @override
  State<FriendsPage> createState() => _FriendsPageState();
}

class _FriendsPageState extends State<FriendsPage> {
  final List<StoryModel> stories = [
    StoryModel(
      id: '1',
      username: 'John Doe',
      profileImagePath: 'assets/profile/prof1.jpg',
      storyImagePath: 'assets/stories/story1.jpg',
      timestamp: DateTime.now().subtract(Duration(hours: 2)),
      isViewed: false,
    ),
    StoryModel(
      id: '2',
      username: 'Jane Smith',
      profileImagePath: 'assets/profile/prof2.jpg',
      storyImagePath: 'assets/stories/story2.jpg',
      timestamp: DateTime.now().subtract(Duration(days: 1)),
      isViewed: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Friends')),
      body: ListView.builder(
        itemCount: stories.length,
        itemBuilder: (context, index) {
          final story = stories[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage(story.profileImagePath),
            ),
            title: Text(story.username),
            subtitle: Text(story.timeAge),
            trailing: Icon(
              story.isViewed ? Icons.visibility : Icons.visibility_off,
              color: story.isViewed ? Colors.grey : Colors.blue,
            ),
            onTap: () {
              setState(() {
                stories[index] = StoryModel(
                  id: story.id,
                  username: story.username,
                  profileImagePath: story.profileImagePath,
                  storyImagePath: story.storyImagePath,
                  timestamp: story.timestamp,
                  isViewed: true,
                );
              });
            },
          );
        },
      ),
    );
  }
}
