import 'package:flutter/Cupertino.dart';
import 'package:flutter/material.dart';

class Comments extends StatefulWidget {
  const Comments({super.key});

  @override
  State<Comments> createState() => _CommentsState();
}

class _CommentsState extends State<Comments> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Comments'),
        Row(
          children: [
              CircleAvatar(
                backgroundColor: Colors.pink,
                radius: 20,
              ),
            SizedBox(width: 10,),
            Text('Username',
            style: TextStyle(fontWeight: FontWeight.bold),),
            Text('Comments yada yada',
            style: TextStyle(color: Colors.grey),),

            SizedBox(width: 100,),
            IconButton(onPressed: (){} ,
                icon: Icon(CupertinoIcons.heart)),
          ],
          ),
        Row(
          children: [
           Text('231likes',
             style: TextStyle(color: Colors.grey),),
            SizedBox(width: 100,),
            Text('Reply',
              style: TextStyle(color: Colors.grey),)
          ],
        )
      ],

    );
  }
}
