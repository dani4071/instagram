import 'package:flutter/material.dart';
import 'package:instagram/responsive/web_screen_layout.dart';
import 'package:instagram/screens/add_post_screen.dart';
import 'package:instagram/screens/feed_screen.dart';

const webScreenSize = 600;


const homeScreenItems = [
  feedScreen(),
  Center(child: Text("search"),),
  addPostScreen(),
  Center(child: Text("notif"),),
  Center(child: Text("profile"),),
];


