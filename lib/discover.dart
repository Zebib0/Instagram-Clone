import 'package:flutter/material.dart';



class Discover extends StatefulWidget {
  const Discover({super.key});

  @override
  State<Discover> createState() => _DiscoverState();
}

class _DiscoverState extends State<Discover> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: 10, // Total items (stories)
      itemBuilder: (context, index) {
        if (index == 0) {
          return GestureDetector(
              onTap: () {
                // Action when the "Card"  is tapped
              },
              child: Card(
                  child: Padding(
                    padding: EdgeInsets.all(10),
                    child: Column(

                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.grey,
                            radius: 30,

                          ),
                          const Text('UserName'),
                          const Text('Additional info'),
                          ElevatedButton(

                              onPressed: () {

                              },
                              child: const Text('Follow')
                          ),
                        ]
                    ),
                  )
              )
          );
        }
      }
      );
  }
}
