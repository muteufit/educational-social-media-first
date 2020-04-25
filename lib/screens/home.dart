import 'package:educational_social_media_first/components/drawer.dart';
import 'package:educational_social_media_first/components/post.dart';
import 'package:educational_social_media_first/constants.dart';
import 'package:educational_social_media_first/models/post.dart';
import 'package:educational_social_media_first/screens/add_post.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

class Home extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: <Widget>[
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                PageTransition(
                  type: PageTransitionType.leftToRight,
                  child: AddPost(),
                ),
              );
            },
          )
        ],
        backgroundColor: buttonColor,
        title: Text('Home'),
      ),
      drawer: DrawerCU(),
      body: ListView.builder(
        shrinkWrap: true,
        itemExtent: 300,
        itemCount: 10,
        itemBuilder: (context, index) {
          return Post(
            PostScheme(
              body:
                  'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.',
              date: '05:20AM',
              fullName: 'Muhammed Abdelrhman',
              likes: 120,
              disLikes: 120,
              title: 'Nerd5000',
              userImageUrl:
                  'https://res.cloudinary.com/teepublic/image/private/s--8sd6TjwV--/c_crop,x_10,y_10/c_fit,w_1109/c_crop,g_north_west,h_709,w_1260,x_-76,y_-171/co_rgb:fffffe,e_colorize,u_Misc:One%20Pixel%20Gray/c_scale,g_north_west,h_709,w_1260/fl_layer_apply,g_north_west,x_-76,y_-171/bo_210px_solid_white/e_overlay,fl_layer_apply,h_709,l_Misc:Art%20Print%20Bumpmap,w_1260/e_shadow,x_6,y_6/c_limit,h_1134,w_1134/c_lpad,g_center,h_1260,w_1260/b_rgb:eeeeee/c_limit,f_jpg,h_630,q_90,w_630/v1474827648/production/designs/700244_1.jpg',
            ),
          );
        },
      ),
    );
  }
}
