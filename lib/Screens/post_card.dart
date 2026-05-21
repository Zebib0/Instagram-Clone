import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/Cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:instagram_clone/comment_screen.dart';



class PostCard extends StatefulWidget {
  const PostCard({super.key});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Instagram Stories Row
        Container(
          height: 110, // Set height for the horizontal ListView
          padding: const EdgeInsets.symmetric(vertical: 10.0),
          //it is for the stories
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 10, // Total items (stories)
            itemBuilder: (context, index) {
              if (index == 0) {
                return GestureDetector(
                  onTap: () {
                    // Action when the "Add Story" button is tapped
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.grey[300],
                              radius: 30,
                              child: Icon(
                                Icons.add, // "Add" icon inside
                                size: 30,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Add Story',
                          style: TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                );
              } else {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Column(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.pink,
                        radius: 30,
                      ),
                      SizedBox(height: 5),
                      Text(
                        'User $index', // Placeholder for user names
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                );
              }
            },
          ),

        ),
        Container(
          child: Column(
              children:[
                Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      child: Image.network('https://images.pexels.com/photos/28996596/pexels-photo-28996596/free-photo-of-young-woman-posing-stylishly-on-urban-steps.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1',
                      ),
                    ),
                    SizedBox(width: 20,),
                    Text('Name'),
                    SizedBox(width: 235),
                    Icon(CupertinoIcons.ellipsis_vertical)
                  ],
                ),
                SizedBox(height: 10,),

                Column(
                  children: [
                    Container(
                      width: 250,
                      child: Padding(padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                        child: Image.network('https://images.pexels.com/photos/28996596/pexels-photo-28996596/free-photo-of-young-woman-posing-stylishly-on-urban-steps.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1'),
                      ),
                    ),
                    SizedBox(height: 20,),
                    Row(
                      children: [
                        SizedBox(width: 20,),
                        IconButton(
                          icon: Icon(CupertinoIcons.heart,
                          size: 30,
                         ),
                          onPressed: () {
                          },
                        ),
                        SizedBox(width: 20,),
                        IconButton(
                          icon: Icon(
                            CupertinoIcons.chat_bubble,
                            size: 30,
                          ),
                          onPressed: () {
                            showModalBottomSheet(
                              context: context,
                              builder: (BuildContext) {
                                return SizedBox(
                                  width: 1000,
                                  height: 400,
                                  child: Stack(
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.all(0),
                                        child: IconButton(
                                          alignment: Alignment.center,
                                          onPressed: (){
                                            Navigator.pop(context);
                                          },
                                          icon: Icon(CupertinoIcons.back),),
                                      ),
                                      // Content below the icon
                                      Positioned.fill(
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Comments(),
                                          ],
                                        ),
                                      ),
                                      // Positioned icon at the top-left

                                    ],
                                  ),
                                );
                              },
                            );
                          },
                        ),

                        SizedBox(width: 20,),
                        IconButton(
                          icon: Icon(CupertinoIcons.paperplane,
                            size: 30,),
                          onPressed: (){

                          },
                        ),
                        SizedBox(width: 200,),
                        IconButton(
                          icon: Icon(CupertinoIcons.bookmark,
                            size: 30,),
                          onPressed: (){

                          },
                        )
                      ],
                    ),
                    SizedBox(height: 10,),
                    Padding(
                      padding: EdgeInsets.all(0),
                        child: Text('1234 likes')),
                    SizedBox(height: 10,),
                    Row(
                      children: [
    Text('User Name',
    style: TextStyle(fontWeight: FontWeight.bold) ,),
                        SizedBox(width: 10,),
                        Text('Desctiption about the post:')


    ]
                    )

                  ],

                )
              ]
          ),
        ),] // Other widgets can be added here
      ,
    );

  }

}

