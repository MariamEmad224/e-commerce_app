import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market/layout/main_layout.dart';
import 'package:market/screens/home_screen.dart';
import 'package:market/screens/intro_screen.dart';
import 'package:market/screens/loginscreen.dart';
import 'package:market/shared/cubit/app_cubit.dart';
import 'package:market/shared/cubit/auth_cubit.dart';
import 'package:market/shared/cubit/category_cubit.dart';
import 'package:market/shared/network/local/cache_helper/cache_helper.dart';
import 'package:market/shared/network/ramote/dio_helper/dio_helper.dart';
import 'generated/l10n.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); // initialize some code natively
  await DioHelper.initializeDio();
  await SharedPreferencesHelper.init();
  await SharedPreferencesHelper.getData(key: 'password');// save password
  runApp( MyApp(
    hasUser: SharedPreferencesHelper.getData(key: "token") != null,
  ));

}

class MyApp extends StatelessWidget {
   final bool  hasUser;
  const MyApp({super.key,required this. hasUser });

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(
          create: (context) =>  AuthCubit(),
        ),
        BlocProvider<AppCubit>(
          create: (context) => AppCubit()..getuserdata(),
        ),
        BlocProvider<CategoryCubit>(
          create: (context) => CategoryCubit(),
        ),

      ],
      child: MaterialApp(
        localizationsDelegates: [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        debugShowCheckedModeBanner: false,
        home: //
        homescreen()// SplashScreen(),
        //hasUser? MainLayout() :login(),
    ),
    );
  }
}


