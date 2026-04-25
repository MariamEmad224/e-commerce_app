import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:market/screens/registerscreen.dart';
import 'package:market/shared/cubit/auth_cubit.dart';
import 'package:market/shared/network/local/cache_helper/cache_helper.dart';
import 'package:market/shared/style/textstyle.dart';

import '../layout/main_layout.dart';
import '../shared/style/colors.dart';
import '../shared/widgets/myTextform.dart';

class login extends StatefulWidget {
  const login({super.key});

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _forkey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.mainBlack,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(
              8.0),
          child: Center(
            child: SingleChildScrollView(
              child: Form(
                key:_forkey ,// محتاجة key يميزها
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Hello ! \n Welcome to Sparkit ',
                        style: GoogleFonts.laila(
                          textStyle:
                          TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        )),
                    SizedBox(
                      height: 30,
                    ),
                Container(
                  height: 650,
                  padding: EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                    child:Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(
                          'Login',
                            style:  GoogleFonts.poppins(
                              textStyle:
                              TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                                color: AppColor.mainBlack,
                              ),
                            )
                        ),
                        SizedBox(height: 20),

                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: textform(
                            hittext: 'E_mail',
                            controller:_emailController ,
                            prefixIcon:Icon( Icons.email_outlined),
                            validator: (value) {
                              // copy code to control on character input in email label
                              final bool emailValid = RegExp(
                                  r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                  .hasMatch(value!);
                              if (!emailValid) {
                                return "This is invalid email";
                              }
                              return null;
                            },
                          ),
                        ),


                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: textform(
                            hittext: 'password',
                            prefixIcon: Icon(Icons.lock_outline_rounded),
                            controller: _passwordController ,
                            validator: (value){
                            },
                            password: true,
                          ),
                        ),
                        SizedBox(
                          height: 20,
                        ),

                        BlocConsumer< AuthCubit,AuthState>(
                             listener: (context,state){
                               var cubit = AuthCubit.get(context);
                               if(state is LoginSuccessfully){
                                 // ScaffoldMessenger.of(context).showSnackBar(
                                 //   const SnackBar(
                                 //     content:
                                 //     Text("Welcome to our app"),
                                 //     backgroundColor: Colors.green,
                                 //   ),
                                 // );

                                 SharedPreferencesHelper.saveData(key: "token",
                                     value: cubit.userModel!.data!.token).then((value) {
                                   if(value){
                                     Navigator.pushAndRemoveUntil(
                                       context,
                                       MaterialPageRoute(
                                           builder: (_) => const MainLayout()),
                                           (route) => false,
                                     );
                                   }
                                 }).catchError((error){

                                 });

                               }
                               if (state is LoginError) {
                                 ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                     content:
                                     Text("Error while login to your account"),


                                     backgroundColor: Colors.red,
                                   ),
                                 );
                               }

                             },
                             builder: (context,state){
                              return state is LoginLoading
                                  ? const Center(
                                child: CircularProgressIndicator(
                                  color: AppColor.mainBlack,
                                ),
                              )
                                  : GestureDetector(
                                onTap: (){
                                  if(_forkey.currentState!.validate()){// اتاكد ان الداتا دخلت بشكل سليم
                                    AuthCubit.get(context).login(
                                        email: _emailController.text,
                                        password: _passwordController.text);


                                  }
                                },
                                child: Container(
                                  width: double.infinity,
                                  height: 55,
                                  decoration: BoxDecoration(
                                    color: AppColor.mainBlack,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Login",
                                      style: AppText.buttonTextStyle(),
                                    ),
                                  ),
                                ),
                              ) ;
                             }),
                         SizedBox(
                           height: 40,
                         ),
                        Row(
                          children: [
                        Expanded(
                        child: Divider(
                        color: Colors.grey[400],
                          thickness: 1.0,
                        ),
                          ),
                         Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text(
                        'or login with',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 16,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Divider(
                        color: Colors.grey[400],
                        thickness: 1.0,
                      ),
                    ),

                  ],
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.facebook, color: Colors.blue),
                              iconSize: 40,
                            ),
                            SizedBox(width: 16),
                            IconButton(
                              onPressed: () {},
                              icon:FaIcon(FontAwesomeIcons.google,
                              color: Colors.green,
                              ),
                              iconSize: 30,

                            ),
                            SizedBox(width: 16),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.apple, color: Colors.black),
                              iconSize: 40,
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(" Don't have account? ",
                              style: AppText.subTitle(),),
                            TextButton
                              (onPressed: (){
                              Navigator.push(context, MaterialPageRoute(builder: (_)=>register()));
                            }, child: Text('Sign up',
                                style:TextStyle(
                                  color:AppColor.mainBlack,
                                  fontWeight:FontWeight.bold,
                                  fontSize: 20,
                                ))),
                          ],
                        ),
                      ],
                    ) ,


                ),



                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
