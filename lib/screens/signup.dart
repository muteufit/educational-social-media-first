import 'package:educational_social_media_first/screens/home.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:educational_social_media_first/components/sign_button.dart';
import 'package:educational_social_media_first/screens/signin.dart';
import 'package:educational_social_media_first/constants.dart';
import 'package:page_transition/page_transition.dart';

class SignUp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 40, horizontal: 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Text(
                  'Sign Up',
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.black,
                  ),
                ),
                SizedBox(
                  height: 40,
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 0, horizontal: 10),
                  decoration: BoxDecoration(
                    color: offWhite,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                          flex: 1,
                          child: FaIcon(
                            FontAwesomeIcons.userTag,
                            size: 15,
                          )),
                      Expanded(
                        flex: 10,
                        child: TextField(
                          keyboardType: TextInputType.text,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Full Name',
                            filled: true,
                            fillColor: offWhite,
                          ),
                          onChanged: (value) {
                            //_user = value;
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 0, horizontal: 10),
                  decoration: BoxDecoration(
                    color: offWhite,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                          flex: 1,
                          child: FaIcon(FontAwesomeIcons.mailBulk, size: 15)),
                      Expanded(
                        flex: 10,
                        child: TextField(
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: 'user@example.com',
                            filled: true,
                            fillColor: offWhite,
                          ),
                          onChanged: (value) {
                            //_email = value;
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 0, horizontal: 10),
                  decoration: BoxDecoration(
                    color: offWhite,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                          flex: 1,
                          child: FaIcon(FontAwesomeIcons.lock, size: 15)),
                      Expanded(
                        flex: 10,
                        child: TextField(
                          keyboardType: TextInputType.text,
                          obscureText: true,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: '*********',
                            filled: true,
                            fillColor: offWhite,
                          ),
                          onChanged: (value) {
                            print(value);
                            //_password = value;
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 30),
                SignButton(
                  fillColor: buttonColor,
                  radius: 10,
                  text: 'Continue',
                  fontColor: Colors.white,
                  onPressed: () {
                    Navigator.push(
                      context,
                      PageTransition(
                        type: PageTransitionType.leftToRight,
                        child: Home(),
                      ),
                    );
                  },
                ),
                SizedBox(
                  height: 20,
                ),
                GestureDetector(
                  child: Text('Sign In Instead'),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      PageTransition(
                        type: PageTransitionType.leftToRight,
                        child: SignIn(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
