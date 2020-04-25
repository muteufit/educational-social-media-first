import 'package:educational_social_media_first/models/post.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Post extends StatefulWidget {
  final PostScheme postScheme;
  Post(this.postScheme);
  @override
  _PostState createState() => _PostState();
}

class _PostState extends State<Post> {
  bool liked;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            SizedBox(height: 10),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                GestureDetector(
                  onTap: () {},
                  child: Row(
                    children: <Widget>[
                      CircleAvatar(
                        backgroundImage: NetworkImage(
                          widget.postScheme.userImageUrl,
                        ),
                        backgroundColor: Colors.blueGrey,
                        radius: MediaQuery.of(context).size.width / 15,
                      ),
                      SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Text(
                            widget.postScheme.fullName,
                            style: TextStyle(fontSize: 20),
                          ),
                          Text(
                            widget.postScheme.date,
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.black38,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  widget.postScheme.title,
                  style: TextStyle(fontSize: 15),
                ),
                SizedBox(height: 5),
                Text(
                  widget.postScheme.body,
                  style: TextStyle(
                    fontSize: 10,
                  ),
                  textAlign: TextAlign.justify,
                ),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    IconButton(
                      icon: FaIcon(
                        FontAwesomeIcons.solidThumbsUp,
                        color: liked == true ? Colors.red : Colors.black38,
                      ),
                      onPressed: () {
                        setState(() => liked == null
                            ? liked = true
                            : liked =
                                liked == false ? liked = true : liked = null);
                      },
                    ),
                    SizedBox(height: 5),
                    Text(
                      widget.postScheme.likes.toString(),
                      style: TextStyle(fontSize: 10),
                    )
                  ],
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    IconButton(
                      icon: FaIcon(
                        FontAwesomeIcons.solidThumbsDown,
                        color: liked == false ? Colors.red : Colors.black38,
                      ),
                      onPressed: () {
                        setState(() => liked == null
                            ? liked = false
                            : liked =
                                liked == true ? liked = false : liked = null);
                      },
                    ),
                    SizedBox(height: 5),
                    Text(
                      widget.postScheme.disLikes.toString(),
                      style: TextStyle(fontSize: 10),
                    )
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
      color: Colors.white,
      margin: EdgeInsets.all(8),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
