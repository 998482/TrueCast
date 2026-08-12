import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:soundapplication/firebase_options.dart';
import 'package:soundapplication/navigation/gorouter.dart';
import 'package:soundapplication/viewmodels/auth_viewmodel.dart';
import 'package:soundapplication/viewmodels/profile_viewmodel.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
   SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.white,
      statusBarIconBrightness: Brightness.light, // Android icons
      statusBarBrightness: Brightness.light,    // iOS
    ),
  );
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) {
            return ProfileViewmodel();
          },
        ),
         ChangeNotifierProvider(
          create: (_) {
            return AuthViewModel();
          },
        ),
      ],

      child: MaterialApp.router(
        routerConfig: routes,
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: .fromSeed(seedColor: Colors.deepPurple),
          fontFamily: 'Lato',
        ),
      ),
    );
  }
}
