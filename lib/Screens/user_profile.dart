import 'package:flutter/material.dart';
import 'add_post.dart';

class UserProfile extends StatelessWidget {
  const UserProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddPost()),
              );
            },
          )
        ],
      ),

      body: Column(
        children: [
          const SizedBox(height: 20),

          const CircleAvatar(radius: 40),

          const Text("UserName"),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const [
              Column(children: [Text("10"), Text("Posts")]),
              Column(children: [Text("200"), Text("Followers")]),
              Column(children: [Text("180"), Text("Following")]),
            ],
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {},
            child: const Text("Edit Profile"),
          ),
        ],
      ),
    );
  }
}