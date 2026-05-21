import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'Screens/post_card.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(
            'Instagram',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 30,
            ),
          ),
          actions: <Widget>[
            IconButton(
              icon: Icon(CupertinoIcons.heart),
              onPressed: () {
                // Your action here
              },
            ),
            IconButton(
              icon: Icon(CupertinoIcons.chat_bubble),
              onPressed: () {

              },
            ),
          ],
        ),
     body: PostCard()

    );
  }
}
