import 'package:flutter/material.dart';
import 'package:mvvm/utility/routes/routes.dart';
import 'package:mvvm/utility/routes/routes_name.dart';
import 'package:mvvm/view/screen/home_page.dart';
import 'package:mvvm/viewmodel/password_view_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => PasswordViewProvider(),
      child: const MyApp(),
    ),
  );
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      initialRoute: RoutesName.login,
      onGenerateRoute: Routes.generateRoute,
    );
  }
}