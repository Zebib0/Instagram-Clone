import 'package:flutter/material.dart';

class Comments extends StatelessWidget {
  const Comments({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Divider(),

        Row(
          children: const [
            CircleAvatar(radius: 15),
            SizedBox(width: 10),
            Expanded(child: Text("Nice post!")),
            Icon(Icons.favorite_border, size: 18),
          ],
        ),

        const SizedBox(height: 10),

        Row(
          children: const [
            Text("12 likes", style: TextStyle(color: Colors.grey)),
            SizedBox(width: 20),
            Text("Reply", style: TextStyle(color: Colors.grey)),
          ],
        ),
      ],
    );
  }
}