import 'package:flutter/material.dart';

import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(top: 8, bottom: 12),
      children: const [
        PostCard(
          userName: 'Kate Agsiwang',
          postContent: 'Hello po.',
          numOfLikes: 100,
          avatarAsset: 'assets/assets/images/loopybb.png',
          date: 'October 11',
        ),
        PostCard(
          userName: 'si kate ulit',
          postContent: 'Lilies<3',
          numOfLikes: 200,
          hasImage: true,
          avatarAsset: 'assets/assets/images/loopy2.jpg',
          imageAsset: 'assets/assets/images/lily.jpg',
          date: 'December 2',
        ),
        PostCard(
          userName: 'caramel',
          postContent: 'meow',
          numOfLikes: 87,
          avatarAsset: 'assets/assets/images/chog.png',
          date: 'November 3',
          hasImage: false,
        ),
        PostCard(
          userName: 'vivi',
          postContent: 'mommy labas tau',
          numOfLikes: 36,
          hasImage: true,
          avatarAsset: 'assets/assets/images/vivi.png',
          imageAsset: 'assets/assets/images/vivi1.png',
          date: 'March 10',
        ),
        PostCard(
          userName: 'yara',
          postContent: 'sleep na q',
          numOfLikes: 72,
          avatarAsset: 'assets/assets/images/pf1.jpg',
          date: 'November 3',
          hasImage: false,
        ),
        PostCard(
          userName: 'sawturn',
          postContent: 'mwhehehe hi',
          numOfLikes: 82,
          avatarAsset: 'assets/assets/images/pf2.jpg',
          date: 'November 3',
          hasImage: false,
        ),
        PostCard(
          userName: 'yara',
          postContent: 'reposted',
          numOfLikes: 65,
          hasImage: true,
          avatarAsset: 'assets/assets/images/pf1.jpg',
          imageAsset: 'assets/assets/images/p1.jpg',
          date: 'November 18',
        ),
        PostCard(
          userName: 'Leviticus',
          postContent: 'mimao xiaomingming',
          numOfLikes: 86,
          avatarAsset: 'assets/assets/images/pf3.png',
          date: 'October 30',
          hasImage: false,
        ),
        PostCard(
          userName: 'Kate Agsiwang',
          postContent: 'dangwa stroll',
          numOfLikes: 65,
          hasImage: true,
          avatarAsset: 'assets/assets/images/loopybb.png',
          imageAsset: 'assets/assets/images/p2.jpg',
          date: 'November 18',
        ),
        PostCard(
          userName: 'yara',
          postContent: 'ble',
          numOfLikes: 54,
          hasImage: true,
          avatarAsset: 'assets/assets/images/pf1.jpg',
          imageAsset: 'assets/assets/images/p3.png',
          date: 'July 15',
        ),
      ],
    );
  }
}
