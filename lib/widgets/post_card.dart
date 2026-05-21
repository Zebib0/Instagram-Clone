import 'package:flutter/material.dart';
import 'comments.dart';

class PostCard extends StatelessWidget {
  const PostCard({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [

        // POST HEADER
        Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: const [
              CircleAvatar(radius: 20),
              SizedBox(width: 10),
              Text("User"),
              Spacer(),
              Icon(Icons.more_vert),
            ],
          ),
        ),

        // POST IMAGE
        Image.network(
          'https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg',
          fit: BoxFit.cover,
        ),

        // ACTIONS
        Row(
          children: [
            IconButton(icon: Icon(Icons.favorite_border), onPressed: () {}),
            IconButton(icon: Icon(Icons.comment), onPressed: () {}),
            IconButton(icon: Icon(Icons.send), onPressed: () {}),
            const Spacer(),
            IconButton(icon: Icon(Icons.bookmark_border), onPressed: () {}),
          ],
        ),

        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Text("123 likes"),
        ),

        const Padding(
          padding: EdgeInsets.all(10),
          child: Text(
            "User: This is a post description",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),

        // COMMENTS
        const Comments(),
      ],
    );
  }
}