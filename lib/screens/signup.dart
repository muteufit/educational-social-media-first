import 'dart:convert';

import 'package:educational_social_media_first/screens/home.dart';
import 'package:educational_social_media_first/services/api_requests.dart';
import 'package:educational_social_media_first/services/toast.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:educational_social_media_first/components/sign_button.dart';
import 'package:educational_social_media_first/screens/signin.dart';
import 'package:educational_social_media_first/constants.dart';
import 'package:http/http.dart';
import 'package:page_transition/page_transition.dart';

class SignUp extends StatelessWidget {
  String _username = '';
  String _firstname = '';
  String _lastname = '';
  String _password = '';

  ApiRequests _apiRequests = ApiRequests();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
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
                            hintText: 'FirstName',
                            filled: true,
                            fillColor: offWhite,
                          ),
                          onChanged: (value) {
                            _firstname = value;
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
                            hintText: 'LastName',
                            filled: true,
                            fillColor: offWhite,
                          ),
                          onChanged: (value) {
                            _lastname = value;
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
                            hintText: 'UserName',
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
                          keyboardType: TextInputType.text,
                          obscureText: true,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: '*********',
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
                SizedBox(height: 30),
                SignButton(
                  fillColor: buttonColor,
                  radius: 10,
                  text: 'Continue',
                  fontColor: Colors.white,
                  onPressed: () async {
                    if (_username == '' ||
                        _password == '' ||
                        _firstname == '' ||
                        _lastname == '') {
                      showToast(
                        backgroundColor: Colors.red,
                        context: context,
                        fontColor: Colors.white,
                        msg: 'Fill All Fields',
                      );
                    } else {
                      var response = await _apiRequests.postData(
                          'https://gitlearn-api.herokuapp.com/authentication/register',
                          {
                            'username': _username,
                            'password': _password,
                            'firstname': _firstname,
                            'lastname': _lastname
                          });

                      if (response.statusCode == 200) {
                        showToast(
                          backgroundColor: buttonColor,
                          context: context,
                          fontColor: Colors.white,
                          msg: 'Signed',
                        );
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          PageTransition(
                            type: PageTransitionType.leftToRight,
                            child: Home(),
                          ),
                        );
                      } else {
                        showToast(
                          backgroundColor: Colors.red,
                          context: context,
                          fontColor: Colors.white,
                          msg: 'Choose another UserName',
                        );
                      }
                    }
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
