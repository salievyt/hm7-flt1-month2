import 'package:flutter/material.dart';
import 'package:hm7/feature/drawer/presentation/drawer.dart';
import 'package:hm7/feature/post/presentation/post.dart';

class MainApp extends StatefulWidget {
  final bool isDarkMode;
  final Function(bool) onThemeChanged;

  const MainApp({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<Post> _posts = [
    Post(
      author: 'Android Developer',
      avatar: 'https://i.pravatar.cc/150?img=1',
      subreddit: 'r/programming',
      title: 'Just released my first Flutter app!',
      content: 'After 3 months of learning Flutter, I finally published my app on the Play Store. It\'s a simple note-taking app but I\'m really proud of it!',
      likes: 245,
      comments: 32,
      timeAgo: '2 часа назад',
      imageUrl: 'https://picsum.photos/seed/flutter/400/200',
    ),
    Post(
      author: 'TechEnthusiast',
      avatar: 'https://i.pravatar.cc/150?img=2',
      subreddit: 'r/technology',
      title: 'The future of AI in mobile development',
      content: 'AI assistants are becoming increasingly integrated into our daily lives. What do you think about AI-powered code completion and bug detection?',
      likes: 892,
      comments: 156,
      timeAgo: '5 часов назад',
    ),
    Post(
      author: 'DesignGuru',
      avatar: 'https://i.pravatar.cc/150?img=3',
      subreddit: 'r/design',
      title: 'Material Design 3 is finally here!',
      content: 'Google\'s new design system brings dynamic color, tonal palettes, and a more modern look. Here are my thoughts on the changes...',
      likes: 567,
      comments: 89,
      timeAgo: '8 часов назад',
      imageUrl: 'https://picsum.photos/seed/design/400/200',
    ),
    Post(
      author: 'CodeNewbie',
      avatar: 'https://i.pravatar.cc/150?img=4',
      subreddit: r'learnprogramming',
      title: 'How I learned to code in 6 months',
      content: 'Sharing my journey from complete beginner to landing my first junior developer job. Here are the resources that helped me the most:',
      likes: 1234,
      comments: 267,
      timeAgo: '12 часов назад',
    ),
    Post(
      author: 'StartupFounder',
      avatar: 'https://i.pravatar.cc/150?img=5',
      subreddit: 'r/startups',
      title: 'We raised \$2M for our app idea!',
      content: 'Very excited to share that our team just closed our seed round. Going to share more details about our product soon!',
      likes: 2100,
      comments: 345,
      timeAgo: '1 день назад',
      imageUrl: 'https://picsum.photos/seed/startup/400/200',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: Row(
          children: [
            const SizedBox(width: 8),
            const Text('GEEKS HOME WORK'),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
          ),
        ],
        leading: IconButton(
          onPressed: () {
            _scaffoldKey.currentState?.openDrawer();
          },
          icon: const Icon(Icons.menu),
        ),
      ),
      drawer: AppDrawer(
        isDarkMode: widget.isDarkMode,
        onThemeChanged: widget.onThemeChanged,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: _posts.length,
        itemBuilder: (context, index) {
          return PostCard(post: _posts[index]);
        },
      ),
    );
  }
}