import 'dart:convert';

import 'package:educational_social_media_first/constants.dart';
import 'package:educational_social_media_first/screens/Home.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:educational_social_media_first/components/sign_button.dart';
import 'package:educational_social_media_first/screens/signup.dart';
import 'package:http/http.dart';
import 'package:page_transition/page_transition.dart';

class SignIn extends StatelessWidget {
  String _password;
  String _username;

  Future postData(Map map) async {
    var response = await post(
      'https://gitlearn-api.herokuapp.com/authentication/authenticate',
      body: json.encode(map),
      headers: {'Content-Type': 'application/json'},
    );
    return response;
  }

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
                  'Sign In',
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
                            FontAwesomeIcons.userCircle,
                            size: 15,
                          )),
                      Expanded(
                        flex: 10,
                        child: TextField(
                          keyboardType: TextInputType.text,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: 'user@example.com',
                            filled: true,
                            fillColor: offWhite,
                          ),
                          onChanged: (value) {
                            _username = value;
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
                          obscureText: true,
                          keyboardType: TextInputType.text,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: '********',
                            filled: true,
                            fillColor: offWhite,
                          ),
                          onChanged: (value) {
                            _password = value;
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          PageTransition(
                            type: PageTransitionType.leftToRight,
                            child: SignUp(),
                          ),
                        );
                      },
                      child: Text(
                        'I don\'t have account',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.black45,
                        ),
                      ),
                    ),
                    Text(
                      'Forgot Password ?',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.black45,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30),
                SignButton(
                  fillColor: buttonColor,
                  onPressed: () async {
                    var response = await postData(
                        {'username': _username, 'password': _password});
                    if (response.statusCode == 200) {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        PageTransition(
                          type: PageTransitionType.leftToRight,
                          child: Home(),
                        ),
                      );
                    } else {
                      print('error');
                    }
                  },
                  radius: 20,
                  fontColor: Colors.white,
                  text: 'Continue',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
