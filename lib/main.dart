// import 'package:ecommerce_fl/app.dart';
// import 'package:ecommerce_fl/utils/constants/colors.dart';
// import 'package:ecommerce_fl/utils/theme/theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:hill_quest/app.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const App());
}
