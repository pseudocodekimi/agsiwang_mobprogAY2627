import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';
import '../screens/detail_screen.dart';

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.imageAsset,
    this.avatarAsset,
    this.imageUrl,
    this.profileImageUrl,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? imageAsset;
  final String? avatarAsset;
  final String? imageUrl;
  final String? profileImageUrl;

  @override
  Widget build(BuildContext context) {
    final avatarPath = profileImageUrl ?? avatarAsset;
    return InkWell( //enhancement 1.1, 2.1
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              userName: userName,
              postContent: postContent,
              date: date,
              numOfLikes: numOfLikes,
              imageUrl: imageUrl ?? imageAsset ?? '',
              profileImageUrl: profileImageUrl ?? avatarAsset ?? '',
            ),
          ),
        );
      },

      child: Card(
        margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: EdgeInsets.all(12.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 22.r,
                    backgroundColor: fbLightPrimary,
                    backgroundImage: avatarPath == null || avatarPath.isEmpty
                        ? null
                        : avatarPath.startsWith('http')
                        ? NetworkImage(avatarPath)
                        : AssetImage(avatarPath),
                    child: avatarPath == null || avatarPath.isEmpty
                        ? const Icon(Icons.person, color: fbPrimary)
                        : null,
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: userName,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            CustomText(
                              text: date,
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                            SizedBox(width: 5.w),
                            Icon(Icons.public, size: 14.sp, color: Colors.grey),
                          ],
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.more_horiz),
                    tooltip: 'More options',
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              CustomText(text: postContent, fontSize: 14),
              if (hasImage || imageUrl != null || imageAsset != null) ...[
                SizedBox(height: 10.h),
                _PostImage(assetPath: imageUrl ?? imageAsset),
              ], // Display the image if hasImage is true or if imageUrl or imageAsset is provided
              SizedBox(height: 8.h),
              Row(
                children: [
                  Icon(Icons.thumb_up, color: fbDarkPrimary, size: 18.sp),
                  SizedBox(width: 5.w),
                  CustomText(
                    text: '$numOfLikes',
                    fontSize: 12,
                    color: fbDarkPrimary,
                  ),
                  const Spacer(),
                  const CustomText(
                    text: '3 comments',
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ],
              ),
              Divider(height: 18.h),
              Row(
                children: [
                  Expanded(
                    child: _PostAction(
                      icon: Icons.thumb_up_outlined,
                      label: 'Like',
                    ),
                  ),
                  Expanded(
                    child: _PostAction(
                      icon: Icons.mode_comment_outlined,
                      label: 'Comment',
                    ),
                  ),
                  Expanded(
                    child: _PostAction(
                      icon: Icons.share_outlined,
                      label: 'Share',
                    ),
                  ),
                ],
              ),
              Divider(height: 18.h),
              Row(
                children: [
                  CircleAvatar(
                    radius: 15.r,
                    backgroundImage: const AssetImage(
                      'assets/assets/images/loopybb.png',
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 10.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: const CustomText(
                        text: 'Write a comment...',
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              const CustomText(
                text: 'View comments',
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PostImage extends StatelessWidget {
  const _PostImage({this.assetPath});

  final String? assetPath;

  @override
  Widget build(BuildContext context) {
    final path = assetPath;
    if (path == null || path.isEmpty) {
      return Container(
        height: 220.h,
        width: double.infinity,
        color: Colors.grey.shade200,
        alignment: Alignment.center,
        child: Icon(Icons.image_outlined, size: 48.sp, color: Colors.grey),
      );
    }

    return Image(
      image: path.startsWith('http') ? NetworkImage(path) : AssetImage(path),
      width: double.infinity,
      height: 220.h,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => Container(
        height: 220.h,
        width: double.infinity,
        color: Colors.grey.shade200,
        alignment: Alignment.center,
        child: Icon(
          Icons.broken_image_outlined,
          size: 48.sp,
          color: Colors.grey,
        ),
      ),
    );
  }
}

class _PostAction extends StatelessWidget {
  const _PostAction({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: () {},
      icon: Icon(icon, size: 18.sp, color: fbDarkPrimary),
      label: CustomText(text: label, fontSize: 12, color: fbDarkPrimary),
      style: TextButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 2.w),
      ),
    );
  }
}
