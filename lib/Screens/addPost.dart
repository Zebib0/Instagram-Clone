import 'package:flutter/material.dart';

class AddPost extends StatefulWidget {
  const AddPost({super.key});

  @override
  State<AddPost> createState() => _AddPostState();
}

class _AddPostState extends State<AddPost> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
              Icons.arrow_back),
          onPressed: (){},
        ),
        title: const Text('Create new post'),
        actions: [
          TextButton(
              onPressed: (){},
              child: const Text(
                  'Next',
              style: TextStyle(
                color: Colors.blueAccent,
                fontWeight: FontWeight.bold,
                fontSize: 16
              ),
              ))
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(70, 200, 70, 100),
            child: Row(
              children: [
                Icon(Icons.camera_alt_rounded,
                size: 100,
                color: Colors.grey,
                ),
                SizedBox(width: 50,),
                Icon(Icons.file_upload,
                size: 100,
                color: Colors.grey,)
              ],
            ),
          )
        ],
      ),
    );
  }
}
