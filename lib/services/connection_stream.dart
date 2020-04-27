import 'dart:async';

import 'package:data_connection_checker/data_connection_checker.dart';

class ConnectStream {
  ConnectStream() {
    _controller.sink.add(_val);

    Timer.periodic(Duration(seconds: 10), (t) async {
      _val = await DataConnectionChecker().hasConnection;
      _controller.sink.add(_val);
    });
  }

  var _val = true;

  final _controller = StreamController<bool>();

  Stream<bool> get stream => _controller.stream;
}
