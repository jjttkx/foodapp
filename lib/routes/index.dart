import 'package:flutter/material.dart';
import 'package:foodapp/pages/Login/index.dart';
import 'package:foodapp/pages/Main/index.dart';

Widget getRouteWidget() {
  return MaterialApp(
    //命名路由
    initialRoute: "/",
    routes: getRootRoutes(),
  );
}

Map<String, Widget Function(BuildContext)> getRootRoutes() {
  return {
    "/": (context) => MainPage(), //主页
    "/login": (context) => LoginPage(), //登录页
  };
}
