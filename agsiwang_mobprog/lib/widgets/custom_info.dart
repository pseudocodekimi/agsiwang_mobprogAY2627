import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarAsset,
    this.avatarUrl,
    this.date = '',
    this.numOfLikes = 0,
    this.imageUrl = '',
  });

  final String name;
  final String post;
  final String description;
  final String? avatarAsset;
  final String? avatarUrl;
  final String date;
  final int numOfLikes;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    final imagePath = avatarUrl?.isNotEmpty == true ? avatarUrl : avatarAsset;
    // Uses avatarUrl if it's not null and not empty, otherwise use avatarAsset
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              userName: name,
              postContent: post,
              date: date,
              numOfLikes: numOfLikes,
              imageUrl: imageUrl,
              profileImageUrl: imagePath ?? '',
            ),
          ),
        );
      },
      child: Container(
        color: Colors.white,
        padding: EdgeInsets.all(15.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 48.w,
              height: 56.h,
              child: CircleAvatar(
                radius: 24.r,
                backgroundColor: fbLightPrimary,
                backgroundImage: imagePath == null || imagePath.isEmpty
                    ? null
                    : imagePath.startsWith('http')
                        ? NetworkImage(imagePath)
                        : AssetImage(imagePath),
                child: imagePath == null || imagePath.isEmpty
                    ? const Icon(Icons.person, color: fbPrimary)
                    : null,
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                  CustomText(text: 'Posted: $post', fontSize: 13),
                  CustomText(
                    text: description,
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () {},
              tooltip: 'More options',
              visualDensity: VisualDensity.compact,
              padding: EdgeInsets.zero,
              constraints: BoxConstraints(minWidth: 32.w, minHeight: 32.h),
              icon: Icon(Icons.more_horiz, size: 20.sp, color: fbDarkPrimary),
            ),
          ],
        ),
      ),
    );
  }
}

/* This class is a custom widget that displays information in a ListTile format.
It takes in parameters for name, post, description, an optional image URL,
and an optional icon. If an image URL is provided, it will display the image;
otherwise, displays the default info icon. */
class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
  });

  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    ImageProvider<Object>? imageProvider;

    if (imageUrl != null && imageUrl!.isNotEmpty) {
      imageProvider = imageUrl!.startsWith('http')
          ? NetworkImage(imageUrl!)
          : AssetImage(imageUrl!);
    }

    return ListTile(
      leading: icon ??
          (imageProvider == null
              ? const Icon(Icons.info_outline)
              : CircleAvatar(backgroundImage: imageProvider)),
      title: Text(name),
      subtitle: Text('$post\n$description'),
    );
  }
}
