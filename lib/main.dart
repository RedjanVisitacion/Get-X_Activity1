import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx/screens/home_screen.dart';
import 'package:getx/screens/login_screen.dart';
import 'package:getx/screens/movie_detail.screen.dart';
import 'controllers/auth_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize GetX controllers
  Get.put(AuthController());
  
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Get-X Movies',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.grey[900],
        primaryColor: Colors.red,
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.red,
          brightness: Brightness.dark,
        ),
      ),
      initialRoute: '/login',
      getPages: [
        GetPage(name: '/login', page: () => LoginScreen()),
        GetPage(name: '/home', page: () => HomeScreen()),
        GetPage(name: '/movie-detail', page: () => MovieDetailScreen()),
      ],
      home: LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}