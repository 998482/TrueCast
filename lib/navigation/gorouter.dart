import 'package:go_router/go_router.dart';
import 'package:soundapplication/model/channels.dart';
import 'package:soundapplication/model/requestChannelName.dart';
import 'package:soundapplication/navigation/routes.dart';
import 'package:soundapplication/view/screens/auth/ConfirmResetScreen.dart';
import 'package:soundapplication/view/screens/auth/CreatenewPassword.dart';
import 'package:soundapplication/view/screens/auth/ForgetPassword.dart';
import 'package:soundapplication/view/screens/auth/LoginScreen.dart';
import 'package:soundapplication/view/screens/auth/ResetPasword.dart';
import 'package:soundapplication/view/screens/auth/Signup.dart';
import 'package:soundapplication/view/screens/auth/VerificationCode.dart';
import 'package:soundapplication/view/screens/home/channelname.dart';
import 'package:soundapplication/view/screens/home/favouriteChannels.dart';
import 'package:soundapplication/view/screens/home/requestListSongs.dart';
import 'package:soundapplication/view/screens/home/requestScreen.dart';
import 'package:soundapplication/view/screens/profile/ProfileScreen.dart';
import 'package:soundapplication/view/screens/profile/settingScreen.dart';
import 'package:soundapplication/view/screens/profile/testPage.dart';
import 'package:soundapplication/view/screens/splash/SplashScreen.dart';
import 'package:soundapplication/view/screens/splash/SplashScreen2.dart';

final GoRouter routes = GoRouter(
  initialLocation: Approutes.shopScreen,
  routes: [
    GoRoute(
      path: Approutes.splash1,
      builder: (context, state) {
        return SplashScreen();
      },
    ),
    GoRoute(
      path: Approutes.splash2,
      builder: (context, state) {
        return SplashScreen2();
      },
    ),
    GoRoute(
      path: Approutes.login,
      builder: (context, state) {
        return LoginScreen();
      },
    ),
    GoRoute(
      path: Approutes.forget,
      builder: (context, state) {
        return ForgottenPassword();
      },
    ),
    GoRoute(
      path: Approutes.createNewPass,
      builder: (context, state) {
        return Createnewpassword();
      },
    ),
    GoRoute(
      path: Approutes.verifiation,
      builder: (context, state) {
        return Verificationcode();
      },
    ),
    GoRoute(
      path: Approutes.favouritechannels,
      builder: (context, state) {
        return Favouritechannels();
      },
    ),
    GoRoute(
      path: Approutes.resetPassword,
      builder: (context, state) {
        return Resetpasword();
      },
    ),
    GoRoute(
      path: Approutes.signup,
      builder: (context, state) {
        return SignupScreen();
      },
    ),
    GoRoute(
      path: Approutes.ConfirmresetPassword,
      builder: (context, state) {
        return Confirmresetscreen();
      },
    ),
    GoRoute(
      path: Approutes.saveProfile,
      builder: (context, state) {
        return ProfileScreen();
      },
    ),
    GoRoute(
      path: Approutes.channelName,
      builder: (context, state) {
        Channels channels = state.extra as Channels;
        return Channelname(channels:channels);
      },
    ),
      GoRoute(
      path: Approutes.requesSong,
      builder: (context, state) {
          Channels channels = state.extra as Channels;
        return Requestscreen(channels:channels);
      },
    ),
    GoRoute(
      path: Approutes.requestListScreen,
      builder: (context, state) {
         Requestchannelname channels = state.extra as Requestchannelname;
        return Requestlistsongs(channels:channels.channel,
        text:channels.text);
      },
    ),
     GoRoute(
      path: Approutes.settingScreen,
      builder: (context, state) {
        return SettingScreen();
      },
    ),
    GoRoute(
      path: Approutes.shopScreen,
      builder: (context, state) {
        return TestPage();
      },
    ),


  ],
);
