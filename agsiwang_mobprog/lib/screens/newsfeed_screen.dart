import 'package:flutter/material.dart';

import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(top: 8, bottom: 12),
      children: const [ 
        /* GENERAL ENHANCEMENT PART:
      - Every post below is a NewsFeedCard widget with its respective parameters, 
      the posts consists of texts and images.
      
      ENHANCEMENT 1:
      - The dynamic posts contains unique values for each parameter of each posts.
      - There are dates associated with each post.
      - The post has a parameter called the hasImage which determines whether an image is displayed or just plain text. */
        NewsFeedCard(
          userName: 'anastasia',
          postContent: 'Hello po.',
          numOfLikes: 100,
          avatarAsset: 'assets/assets/images/loopybb.png',
          date: 'October 11',
        ),
        NewsFeedCard(
          userName: 'si kate ulit',
          postContent: 'Lilies<3',
          numOfLikes: 200,
          hasImage: true,
          avatarAsset: 'assets/assets/images/loopy2.jpg',
          imageAsset: 'assets/assets/images/lily.jpg',
          date: 'December 2',
        ),
        NewsFeedCard(
          userName: 'caramel',
          postContent: 'meow',
          numOfLikes: 87,
          avatarAsset: 'assets/assets/images/chog.png',
          date: 'November 3',
          hasImage: false,
        ),
        NewsFeedCard(
          userName: 'vivi',
          postContent: 'mommy labas tau',
          numOfLikes: 36,
          hasImage: true,
          avatarAsset: 'assets/assets/images/vivi.png',
          imageAsset: 'assets/assets/images/vivi1.png',
          date: 'March 10',
        ),
        NewsFeedCard(
          userName: 'yara',
          postContent: 'sleep na q',
          numOfLikes: 72,
          avatarAsset: 'assets/assets/images/pf1.jpg',
          date: 'November 3',
          hasImage: false,
        ),
        NewsFeedCard(
          userName: 'sawturn',
          postContent: 'mwhehehe hi',
          numOfLikes: 82,
          avatarAsset: 'assets/assets/images/pf2.jpg',
          date: 'November 3',
          hasImage: false,
        ),
        NewsFeedCard(
          userName: 'yara',
          postContent: 'reposted',
          numOfLikes: 65,
          hasImage: true,
          avatarAsset: 'assets/assets/images/pf1.jpg',
          imageAsset: 'assets/assets/images/p1.jpg',
          date: 'November 18',
        ),
        NewsFeedCard(
          userName: 'Leviticus',
          postContent: 'mimao xiaomingming',
          numOfLikes: 86,
          avatarAsset: 'assets/assets/images/pf3.png',
          date: 'October 30',
          hasImage: false,
        ),
        NewsFeedCard(
          userName: 'anastasia',
          postContent: 'dangwa stroll',
          numOfLikes: 65,
          hasImage: true,
          avatarAsset: 'assets/assets/images/loopybb.png',
          imageAsset: 'assets/assets/images/p2.jpg',
          date: 'November 18',
        ),
        NewsFeedCard(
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
