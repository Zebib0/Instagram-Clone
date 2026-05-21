import 'package:flutter/material.dart';

class ProfilePhotos extends StatefulWidget {
  const ProfilePhotos({super.key});

  @override
  State<ProfilePhotos> createState() => _ProfilePhotosState();
}

class _ProfilePhotosState extends State<ProfilePhotos> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.vertical,
      itemCount: 10, // Total items (stories)
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: (){},
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Expanded(
              flex: 1,
              child: Row(
                children: [
                  Card(
                    child: Image.network('https://unsplash.com/photos/a-wave-in-the-ocean-gOHFF6v53qY'),
                  )
                ],
              ),
            ),
          ),
        );
      });
  }
}
