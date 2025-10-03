import 'package:flutter/material.dart';

class NewsFeed extends StatefulWidget {
  const NewsFeed({super.key});

  @override
  State<NewsFeed> createState() => _NewsFeedState();
}

class _NewsFeedState extends State<NewsFeed> {
  final List<Map<String, String>> posts = [
    {
      'username': 'John Doe',
      'profileImage': 'assets/profile/prof1.jpg',
      'content': 'Just had an amazing lunch!',
      'postImage': 'assets/posts/lunch.jpg',
    },
    {
      'username': 'Jane Smith',
      'profileImage': 'assets/profile/prof2.jpg',
      'content': 'Loving the new bike trail!',
      'postImage': 'assets/posts/bike.jpg',
    },
  ];

  Widget buildPostCard(Map<String, String> post) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage(post['profileImage']!),
            ),
            title: Text(post['username']!),
            subtitle: const Text('2h ago'),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(post['content']!),
          ),
          const SizedBox(height: 8),
          Image.asset(post['postImage']!, fit: BoxFit.cover),
          const ButtonBar(
            alignment: MainAxisAlignment.spaceAround,
            children: [
              Icon(Icons.thumb_up_alt_outlined),
              Icon(Icons.comment_outlined),
              Icon(Icons.share_outlined),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Image.asset("assets/icon/logo.png", height: 80),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
          const DrawerButton(),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Divider(),
            ...posts.map(buildPostCard).toList(),
          ],
        ),
      ),
    );
  }
}
