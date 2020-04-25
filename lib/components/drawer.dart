import 'package:educational_social_media_first/screens/category.dart';
import 'package:educational_social_media_first/screens/signin.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:page_transition/page_transition.dart';

class DrawerCU extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: <Widget>[
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.fill,
                colorFilter: ColorFilter.mode(
                  Colors.black38,
                  BlendMode.darken,
                ),
                image: NetworkImage(
                  'https://res.cloudinary.com/teepublic/image/private/s--8sd6TjwV--/c_crop,x_10,y_10/c_fit,w_1109/c_crop,g_north_west,h_709,w_1260,x_-76,y_-171/co_rgb:fffffe,e_colorize,u_Misc:One%20Pixel%20Gray/c_scale,g_north_west,h_709,w_1260/fl_layer_apply,g_north_west,x_-76,y_-171/bo_210px_solid_white/e_overlay,fl_layer_apply,h_709,l_Misc:Art%20Print%20Bumpmap,w_1260/e_shadow,x_6,y_6/c_limit,h_1134,w_1134/c_lpad,g_center,h_1260,w_1260/b_rgb:eeeeee/c_limit,f_jpg,h_630,q_90,w_630/v1474827648/production/designs/700244_1.jpg',
                ),
              ),
            ),
            currentAccountPicture: CircleAvatar(
              backgroundImage: NetworkImage(
                'https://res.cloudinary.com/teepublic/image/private/s--8sd6TjwV--/c_crop,x_10,y_10/c_fit,w_1109/c_crop,g_north_west,h_709,w_1260,x_-76,y_-171/co_rgb:fffffe,e_colorize,u_Misc:One%20Pixel%20Gray/c_scale,g_north_west,h_709,w_1260/fl_layer_apply,g_north_west,x_-76,y_-171/bo_210px_solid_white/e_overlay,fl_layer_apply,h_709,l_Misc:Art%20Print%20Bumpmap,w_1260/e_shadow,x_6,y_6/c_limit,h_1134,w_1134/c_lpad,g_center,h_1260,w_1260/b_rgb:eeeeee/c_limit,f_jpg,h_630,q_90,w_630/v1474827648/production/designs/700244_1.jpg',
              ),
              backgroundColor: Colors.blueGrey,
              radius: MediaQuery.of(context).size.width / 15,
            ),
            accountName: Text(
              'Muhammed',
              style: TextStyle(color: Colors.black),
            ),
            accountEmail: Text(
              'user@example.com',
              style: TextStyle(color: Colors.black),
            ),
          ),
          ListTile(
            leading: FaIcon(FontAwesomeIcons.bookReader),
            title: Text('FrontEnd'),
            onTap: () {
              Navigator.push(
                context,
                PageTransition(
                  type: PageTransitionType.leftToRight,
                  child: Category(
                    category: 'FrontEnd',
                  ),
                ),
              );
            },
          ),
          ListTile(
            leading: FaIcon(FontAwesomeIcons.bookReader),
            title: Text('Android'),
            onTap: () {
              Navigator.push(
                context,
                PageTransition(
                  type: PageTransitionType.leftToRight,
                  child: Category(
                    category: 'Android',
                  ),
                ),
              );
            },
          ),
          ListTile(
            leading: FaIcon(FontAwesomeIcons.bookReader),
            title: Text('JavaScript'),
            onTap: () {
              Navigator.push(
                context,
                PageTransition(
                  type: PageTransitionType.leftToRight,
                  child: Category(
                    category: 'JavaScript',
                  ),
                ),
              );
            },
          ),
          ListTile(
            leading: FaIcon(FontAwesomeIcons.bookReader),
            title: Text('BackEnd'),
            onTap: () {
              Navigator.push(
                context,
                PageTransition(
                  type: PageTransitionType.leftToRight,
                  child: Category(
                    category: 'BackEnd',
                  ),
                ),
              );
            },
          ),
          ListTile(
            leading: FaIcon(FontAwesomeIcons.bookReader),
            title: Text('Flutter'),
            onTap: () {
              Navigator.push(
                context,
                PageTransition(
                  type: PageTransitionType.leftToRight,
                  child: Category(
                    category: 'Flutter',
                  ),
                ),
              );
            },
          ),
          ListTile(
            leading: FaIcon(FontAwesomeIcons.bookReader),
            title: Text('React.js'),
            onTap: () {
              Navigator.push(
                context,
                PageTransition(
                  type: PageTransitionType.leftToRight,
                  child: Category(
                    category: 'React.js',
                  ),
                ),
              );
            },
          ),
          ListTile(
            leading: FaIcon(FontAwesomeIcons.doorOpen),
            title: Text('SignOut'),
            onTap: () {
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
    );
  }
}
