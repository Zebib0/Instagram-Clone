import 'package:flutter/Cupertino.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:instagram_clone/Screens/addPost.dart';
import 'package:instagram_clone/discover.dart';
import 'package:instagram_clone/profile_photos.dart';



void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: UserProfile(),
    );
  }
}

class UserProfile extends StatefulWidget {
  const UserProfile({super.key});

  @override
  State<UserProfile> createState() => _UserProfileState();
}

class _UserProfileState extends State<UserProfile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: (){
              AddPost();
            },
            icon: const Icon(CupertinoIcons.add_circled),
          ),
          IconButton(onPressed: (){},
              icon: const Icon(CupertinoIcons.line_horizontal_3))
        ],
          title: const Text('UserName'),
        centerTitle: false,

      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
        children: [
          Row(
            children: [
              Column(
                children : [
                  CircleAvatar(
                    radius: 40,
                    child: Image.network('https://www.pexels.com/video/woman-enjoying-iced-green-tea-outdoors-29082800/'),

                  ),
                  const SizedBox(height: 20),
                  const Text('UserName'),
                  const Text('Bio',
                    style: TextStyle(
                    ),),
                ]
              ),
              const SizedBox(width: 50),
              Expanded(
                flex: 2,
                child: Row(
                  children: [
                    buildStatColumn(10, 'Posts'),
                    const SizedBox(width: 10,),
                    buildStatColumn(10, 'Followers'),
                    const SizedBox(width: 10,),
                    buildStatColumn(10, 'Following'),

                  ],
                ),
              ),
              const SizedBox(width: 20),


            ]
          ),

          Row(
            children: [
              Expanded(
                flex: 4,
                child: ElevatedButton(onPressed: (){},
                    child: const Text('Edit Profile')),
              ),
              Expanded(
                flex: 4,
                child: ElevatedButton(onPressed: (){},
                    child: const Text('Share Profile')),
              ),
              Expanded(
                flex: 1,
                child: IconButton(onPressed: (){},
                    icon: const Icon(CupertinoIcons.profile_circled) ),
              ),
            ],
          ),
          SizedBox(height: 20,),
          const Text('Discover people'),


         Row(
           children : [
             Expanded(
               flex: 4,
               child: IconButton(
                  icon: const Icon(CupertinoIcons.square_split_2x2,
                  size: 30,),
                  onPressed: (){
                    ProfilePhotos();
                   },
                  )
            ),
            Expanded(

              flex: 4,
              child: IconButton(
              icon: const Icon(CupertinoIcons.film,
    size: 30,),
    onPressed: (){

    },
    )
              ),
              Expanded(
              flex: 4,
              child: IconButton(
              icon: const Icon(CupertinoIcons.profile_circled,
    size: 30,),
    onPressed: (){

    },
    )
              ),
           ]
         )
      ],
      ),),
    );
  }
  Column buildStatColumn(int number, String label){
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
      Text(number.toString(),
      style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 22
      ),),
          Text(
          label,
    style: const TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 18,
    color: Colors.grey
    )),
      ],
    );
  }
}
