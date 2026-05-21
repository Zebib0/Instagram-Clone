import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'home_screen.dart';
import 'Screens/addPost.dart';
import 'search.dart';
import 'reels.dart';
import 'Screens/user_profile.dart';


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _currentIndex = 0;
  List<Widget> screens = const [
    HomeScreen(),
    Search(),
    AddPost(),
    Reels(),
    UserProfile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: screens[_currentIndex],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
          onTap:(int _newIndex){
          setState(() {
            _currentIndex = _newIndex;
          });
          },
        items: const [
          BottomNavigationBarItem(
              label: 'Home',
            icon: Icon(CupertinoIcons.home,
              color: Colors.grey,),
          ),
          BottomNavigationBarItem(
            label: 'Search',
            icon: Icon(CupertinoIcons.search,
              color: Colors.grey,),
          ),
          BottomNavigationBarItem(
            label: 'Add post',
            icon: Icon(CupertinoIcons.add_circled,
              color: Colors.grey,),
          ),
          BottomNavigationBarItem(
            label: 'Reels',
            icon: Icon(CupertinoIcons.film,
            color: Colors.grey,),
          ),
          BottomNavigationBarItem(
            label: 'Profile',
            icon: Icon(CupertinoIcons.person_circle,
              color: Colors.grey,),
          ),

        ],
        ),
      );

  }
}
