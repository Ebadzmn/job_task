import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobtask/list/data/controller_binder.dart';
import 'package:jobtask/list/ui/screens/list_screen.dart';
import 'package:jobtask/movie/ui/screen/movie_page.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding: ControllerBinder(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF11161F)
      ),


        home: const MoviePage(),
      // home: const ListScreen(),


    );

  }
}
