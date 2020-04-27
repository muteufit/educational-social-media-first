import 'package:educational_social_media_first/constants.dart';
import 'package:educational_social_media_first/screens/home.dart';
import 'package:educational_social_media_first/services/connection_stream.dart';
import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      darkTheme: ThemeData.dark(),
      theme: ThemeData(
        appBarTheme: AppBarTheme(color: buttonColor),
        fontFamily: 'Lato',
      ),
      home: Home(),
    );
  }
}
