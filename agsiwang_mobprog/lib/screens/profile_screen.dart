import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_text.dart';

import '../constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: const DecorationImage(
                        image: AssetImage(
                          'assets/assets/images/chog2.png',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        const CircleAvatar(
                          radius: 50,
                          backgroundImage: NetworkImage(
                            'https://i.pinimg.com/736x/3f/30/7a/3f307a3bb1cb0f4c689f7eadd4a41367.jpg',
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              /* ENHANCEMENT 1 and 2: This section is where I edited the profile name, followers, and following */
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'Kate Agsiwang',
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    Row(
                      children: [
                        CustomText(
                          text: '100k',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: '412',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(buttonName: 'Follow', onPressed: () {}),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          onPressed: () {},
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: fbDarkPrimary,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    /* ENHANCEMENT 3: This method calls the PostCard widget from post_card.dart to create a wall of posts */
    return Column(
      children: [
        PostCard(
          userName: 'Kate Agsiwang',
          postContent: 'Dubai Chewy Cookie',
          numOfLikes: 56,
          date: 'March 13',
          profileImageUrl:
              'https://i.pinimg.com/736x/3f/30/7a/3f307a3bb1cb0f4c689f7eadd4a41367.jpg',
        ),
        PostCard(
          userName: 'Kate Agsiwang',
          postContent: 'huy',
          numOfLikes: 112,
          date: 'November 28',
          imageUrl: 'https://i.pinimg.com/736x/8e/29/49/8e2949b5efd34577b352afc091e5deea.jpg',
          profileImageUrl:
              'https://i.pinimg.com/736x/3f/30/7a/3f307a3bb1cb0f4c689f7eadd4a41367.jpg',
        ),
        PostCard(
          userName: 'Kate Agsiwang',
          postContent: 'ble',
          numOfLikes: 86,
          date: 'May 10',
          imageUrl: 'https://i.pinimg.com/736x/cb/de/08/cbde086fbdd4752714923451732234c1.jpg',
          profileImageUrl: 'https://i.pinimg.com/736x/3f/30/7a/3f307a3bb1cb0f4c689f7eadd4a41367.jpg',
        ),
      ],
    );
  }

  Widget _about() {
    /* ENHANCEMENT 4: This widget calls the CustomInformation widget 
    from custom_info.dart to create a list of information about me */
    return Column(
      children: [
        CustomInformation(
          name: 'Works at',
          post: 'Karinderya! in Roblox',
          description: 'Tagabantay ng sinaing',
          icon: Icon(Icons.work, size: ScreenUtil().setSp(35)),
        ),
        CustomInformation(
          name: 'Studies at',
          post: 'National University',
          description: 'BSIT MWA',
          icon: Icon(Icons.school, size: ScreenUtil().setSp(35)),
        ),
        CustomInformation(
          name: 'Pet',
          post: '1 cat',
          description: 'Caramel',
          icon: Icon(Icons.pets, size: ScreenUtil().setSp(35)),
        ),
      ],
    );
  }

  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: <Widget>[
        Image.network('https://i.pinimg.com/736x/7c/41/c6/7c41c66d40218a75e290ecf535859921.jpg', fit: BoxFit.cover),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[100],
          child: Image.network(
            'https://i.pinimg.com/1200x/fa/99/df/fa99df9b73ef947dc2ea21ba41624afc.jpg',
            fit: BoxFit.cover,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.teal[200],
            image: const DecorationImage(
              image: NetworkImage('https://i.pinimg.com/736x/af/3f/f9/af3ff988e4e96f56c1d4dd8aaae7e850.jpg'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[300],
          child: Image.network(
            'https://i.pinimg.com/736x/ad/d0/d7/add0d7c920d129958144a195d0ea5e2e.jpg',
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }
}
