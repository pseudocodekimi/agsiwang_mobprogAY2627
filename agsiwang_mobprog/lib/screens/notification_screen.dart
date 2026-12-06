import 'package:flutter/material.dart';

import '../constants.dart';
import '../widgets/custom_info.dart' as notification_widget;

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const _notifications = <notification_widget.Notification>[
    notification_widget.Notification(
      name: 'caramel',
      post: 'meow',
      description: "caramel posted an update.",
      avatarAsset: 'assets/assets/images/chog.png',
    ),
    notification_widget.Notification(
      name: 'vivi',
      post: 'mommy labas tau',
      description: "vivi posted a photo update.",
      avatarAsset: 'assets/assets/images/vivi.png',
    ),
    notification_widget.Notification(
      name: 'Kate Agsiwang',
      post: 'Hello, World!',
      description: "liked si kate ulit's post",
      avatarAsset: 'assets/assets/images/loopybb.png',
    ),
    notification_widget.Notification(
      name: 'yara',
      post: 'sleep na q',
      description: "yara posted an update.",
      avatarAsset: 'assets/assets/images/pf1.jpg',
    ),
    notification_widget.Notification(
      name: 'si kate ulit',
      post: 'meow',
      description: "liked caramel's post",
      avatarAsset: 'assets/assets/images/loopy2.jpg',
    ),
    notification_widget.Notification(
      name: 'Leviticus',
      post: 'meow',
      description: "commented on caramel's post",
      avatarAsset: 'assets/assets/images/pf3.png',
    ),
    notification_widget.Notification(
      name: 'caramel',
      post: 'mommy labas tau',
      description: "liked vivi's photo post",
      avatarAsset: 'assets/assets/images/chog.png',
    ),
    notification_widget.Notification(
      name: 'sawturn',
      post: 'mwhehehe hi',
      description: "sawturn posted an update.",
      avatarAsset: 'assets/assets/images/pf2.jpg',
    ),
    notification_widget.Notification(
      name: 'vivi',
      post: 'sleep na q',
      description: "vivi shared a post.",
      avatarAsset: 'assets/assets/images/vivi.png',
    ),
    notification_widget.Notification(
      name: 'si kate ulit',
      post: 'Lilies<3',
      description: "si kate ulit posted a photo update.",
      avatarAsset: 'assets/assets/images/loopy2.jpg',
    ),
    notification_widget.Notification(
      name: 'Kate Agsiwang',
      post: 'rb?',
      description: "Kate Agsiwang posted an update.",
      avatarAsset: 'assets/assets/images/loopybb.png',
    ),
    notification_widget.Notification(
      name: 'Leviticus',
      post: 'hi bb',
      description: "Leviticus posted an update.",
      avatarAsset: 'assets/assets/images/pf3.png',
    ),
    notification_widget.Notification(
      name: 'caramel',
      post: 'reposted',
      description: "caramel shared a post.",
      avatarAsset: 'assets/assets/images/chog.png',
    ),
    notification_widget.Notification(
      name: 'vivi',
      post: 'reposted',
      description: "vivi shared a post.",
      avatarAsset: 'assets/assets/images/vivi.png',
    ),
    notification_widget.Notification(
      name: 'yara',
      post: 'ble',
      description: "yara posted an update.",
      avatarAsset: 'assets/assets/images/pf1.jpg',
    ),
    notification_widget.Notification(
      name: 'si kate ulit',
      post: 'loopy na ako bye',
      description: "si kate ulit posted an update.",
      avatarAsset: 'assets/assets/images/loopy2.jpg',
    ),
    notification_widget.Notification(
      name: 'sawturn',
      post: 'ano ba cno ba kau',
      description: "sawturn posted an update.",
      avatarAsset: 'assets/assets/images/pf2.jpg',
    ),
    notification_widget.Notification(
      name: 'Leviticus',
      post: 'reposted',
      description: "Leviticus shared a post.",
      avatarAsset: 'assets/assets/images/pf3.png',
    ),
    notification_widget.Notification(
      name: 'Kate Agsiwang',
      post: 'ble',
      description: "Kate Agsiwang posted an update.",
      avatarAsset: 'assets/assets/images/loopybb.png',
    ),
    notification_widget.Notification(
      name: 'caramel',
      post: 'hi ming',
      description: "caramel posted an update.",
      avatarAsset: 'assets/assets/images/chog.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.white,
      child: ListView.separated(
        padding: EdgeInsets.zero,
        itemCount: _notifications.length,
        itemBuilder: (context, index) => _notifications[index],
        separatorBuilder: (context, index) =>
            const Divider(height: 1, thickness: 1, color: fbLightPrimary),
      ),
    );
  }
}
