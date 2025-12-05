import 'package:ecommerce_app/views/homepage/home_page.dart';
import 'package:ecommerce_app/views/mainpage/main_page.dart';
import 'package:ecommerce_app/views/product_detail/product_detail.dart';
import 'package:ecommerce_app/views/splashpage/splash_page.dart';
import 'package:ecommerce_app/views/auth/login_page.dart';

var routes = {
  SplashPage().routeName: (context) => SplashPage(),
  MainPage().routeName: (context) => MainPage(),
  HomePage().routeName: (context) => HomePage(),
  ProductDetail().routeName: (context) => ProductDetail(),
  '/login': (context) => LoginPage(),
};
