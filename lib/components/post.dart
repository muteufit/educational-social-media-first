import 'package:educational_social_media_first/models/post.dart';
import 'package:educational_social_media_first/screens/post_page.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:page_transition/page_transition.dart';

class Post extends StatelessWidget {
  final PostScheme postScheme;
  Post(this.postScheme);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              postScheme.date,
              style: TextStyle(
                fontSize: 20,
                color: Colors.black38,
              ),
            ),
            ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(
                  postScheme.userImageUrl,
                ),
                backgroundColor: Colors.blueGrey,
                radius: MediaQuery.of(context).size.width / 15,
              ),
              title: Text(
                postScheme.title,
                style:
                    TextStyle(fontSize: MediaQuery.of(context).size.width / 15),
              ),
              subtitle: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  FaIcon(
                    FontAwesomeIcons.bookReader,
                    color: Colors.black38,
                  ),
                  SizedBox(
                    width: 5,
                  ),
                  Text(
                    postScheme.fullName,
                    style: TextStyle(
                        fontSize: MediaQuery.of(context).size.width / 20),
                  ),
                ],
              ),
              trailing: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      PageTransition(
                        type: PageTransitionType.leftToRight,
                        child: PostPage(
                          id: postScheme.id,
                          title: postScheme.title,
                        ),
                      ),
                    );
                  },
                  child: FaIcon(FontAwesomeIcons.arrowRight)),
            ),
          ],
        ),
      ),
      color: Colors.white,
      margin: EdgeInsets.all(10),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
