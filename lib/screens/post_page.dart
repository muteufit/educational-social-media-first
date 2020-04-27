import 'package:flutter/material.dart';

class PostPage extends StatelessWidget {
  final int id;
  final String title;
  PostPage({this.id, this.title});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: Center(
        child: Text('post id = $id'),
      ),
    );
  }
}
