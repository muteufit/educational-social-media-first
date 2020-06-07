import 'package:data_connection_checker/data_connection_checker.dart';
import 'package:educational_social_media_first/components/drawer.dart';
import 'package:educational_social_media_first/components/post.dart';
import 'package:educational_social_media_first/models/post.dart';
import 'package:educational_social_media_first/screens/add_post.dart';
import 'package:educational_social_media_first/services/api_requests.dart';
import 'package:educational_social_media_first/services/connection_stream.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

class Home extends StatefulWidget {
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  ApiRequests _apiRequests = ApiRequests();

  var _streamSub = ConnectStream().stream;

  initStream() {
    _streamSub.listen(
      (status) async {
        if (status == false) {
          checkConnection();
          //todo here you put offline logic
        }
      },
    );
  }

  bool connected = true;

  checkConnection() async {
    connected = await DataConnectionChecker().hasConnection;
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    //initStream();
    // checkConnection();
  }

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
        title: Text('Home'),
      ),
      backgroundColor: Colors.white.withOpacity(0.9),
      drawer: DrawerCU(),
      body: //connected
          // ? FutureBuilder(
          //     future: _apiRequests
          //         .getData('https://gitlearn-api.herokuapp.com/post/all'),
          //     builder: (context, snapshot) {
          //       if (snapshot.connectionState == ConnectionState.done) {
          //         List reversedList = snapshot.data.reversed.toList();
          //         return ListView.builder(
          //           shrinkWrap: true,
          //           itemCount: snapshot.data.length,
          //           itemBuilder: (context, index) {
          //             var data = reversedList[index];
          //             return Post(
          //               // PostScheme(
          //   id: data['id'],
          //   body: data['content'],
          //   date:
          //       '${data['creationDateTime']['dayOfMonth']}/${data['creationDateTime']['monthValue']}/${data['creationDateTime']['year']}   ${data['creationDateTime']['hour']}:${data['creationDateTime']['minute']}',
          //   fullName:
          //       '${data['owner']['firstname']} ${data['owner']['lastname']}',
          //   likes: 120,
          //   disLikes: 120,
          //   title: data['title'],
          //   userImageUrl:
          //       'https://res.cloudinary.com/teepublic/image/private/s--8sd6TjwV--/c_crop,x_10,y_10/c_fit,w_1109/c_crop,g_north_west,h_709,w_1260,x_-76,y_-171/co_rgb:fffffe,e_colorize,u_Misc:One%20Pixel%20Gray/c_scale,g_north_west,h_709,w_1260/fl_layer_apply,g_north_west,x_-76,y_-171/bo_210px_solid_white/e_overlay,fl_layer_apply,h_709,l_Misc:Art%20Print%20Bumpmap,w_1260/e_shadow,x_6,y_6/c_limit,h_1134,w_1134/c_lpad,g_center,h_1260,w_1260/b_rgb:eeeeee/c_limit,f_jpg,h_630,q_90,w_630/v1474827648/production/designs/700244_1.jpg',
          // ),
          ListView.builder(
              itemCount: 10,
              itemBuilder: (ctx, index) {
                return Post(
                  PostScheme(
                    id: 1,
                    body: 'some bla bla',
                    date: '07/06/2020 01:44',
                    fullName: 'Muhammed AbdElrhman',
                    likes: 120,
                    disLikes: 120,
                    title: 'How To Be a better Person?',
                    userImageUrl:
                        'https://res.cloudinary.com/teepublic/image/private/s--8sd6TjwV--/c_crop,x_10,y_10/c_fit,w_1109/c_crop,g_north_west,h_709,w_1260,x_-76,y_-171/co_rgb:fffffe,e_colorize,u_Misc:One%20Pixel%20Gray/c_scale,g_north_west,h_709,w_1260/fl_layer_apply,g_north_west,x_-76,y_-171/bo_210px_solid_white/e_overlay,fl_layer_apply,h_709,l_Misc:Art%20Print%20Bumpmap,w_1260/e_shadow,x_6,y_6/c_limit,h_1134,w_1134/c_lpad,g_center,h_1260,w_1260/b_rgb:eeeeee/c_limit,f_jpg,h_630,q_90,w_630/v1474827648/production/designs/700244_1.jpg',
                  ),
                );
              }),
    );

    //             } else if (snapshot.connectionState ==
    //                 ConnectionState.waiting) {
    //               return Center(
    //                 child: CircularProgressIndicator(),
    //               );
    //             } else {
    //               return Center(
    //                 child: Text('ErroR'),
    //               );
    //             }
    //           },
    //         )
    //       : Center(
    //           child: Column(
    //           children: <Widget>[
    //             Icon(
    //               Icons.signal_wifi_off,
    //               size: MediaQuery.of(context).size.width / 20,
    //             ),
    //             SizedBox(
    //               height: MediaQuery.of(context).size.width / 10,
    //             ),
    //             Text('Offline'),
    //           ],
    //         )),
    // );
  }
}
