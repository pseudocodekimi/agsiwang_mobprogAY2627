import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.avatarAsset,
  });

  final String name;
  final String post;
  final String description;
  final String avatarAsset;

  @override
  Widget build(BuildContext context) {
    return Container(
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
              backgroundImage: AssetImage(avatarAsset),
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
    );
  }
}
