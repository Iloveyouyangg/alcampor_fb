import 'package:flutter/material.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  final List<Map<String, String>> notifications = [
    {
      'title': 'John liked your post',
      'time': '2h ago',
      'avatar': 'assets/profile/prof1.jpg',
    },
    {
      'title': 'Jane commented: "Nice shot!"',
      'time': '5h ago',
      'avatar': 'assets/profile/prof2.jpg',
    },
    {
      'title': 'You have a new friend request',
      'time': '1d ago',
      'avatar': 'assets/profile/prof3.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final item = notifications[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage(item['avatar']!),
            ),
            title: Text(item['title']!),
            subtitle: Text(item['time']!),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Handle tap
            },
          );
        },
      ),
    );
  }
}
