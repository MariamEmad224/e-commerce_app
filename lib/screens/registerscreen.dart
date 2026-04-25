import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:market/screens/loginscreen.dart';
import 'package:market/shared/style/textstyle.dart';
import 'package:market/shared/widgets/myTextform.dart';

import '../layout/main_layout.dart';
import '../shared/cubit/auth_cubit.dart';
import '../shared/network/local/cache_helper/cache_helper.dart';
import '../shared/style/colors.dart';

class register extends StatefulWidget {
  const register({super.key});

  @override
  State<register> createState() => _registerState();
}

class _registerState extends State<register> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _forkey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.mainBlack,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: SingleChildScrollView(
              child: Form(
                key: _forkey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 20,
                    ),

                    Text('Create Account ! \n ', style: GoogleFonts.laila(
                      textStyle:
                      TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    )),

                    Container(
                      height: 650,
                      padding: EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Align(
                              alignment: Alignment.topLeft,
                              child: TextButton(
                                  onPressed: (){
                                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>login()));
                                  }, child:Text('<- Back to login',
                                style:  GoogleFonts.poppins(
                                  textStyle:
                                  TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: AppColor.mainBlack,
                                  ),
                                )) ),
                            ),
                            textform(hittext: 'Name', prefixIcon: Icon(Icons.person), controller: _nameController, validator: (value){}),
                            SizedBox(
                              height: 10,
                            ),
                            textform(hittext: 'Phone', prefixIcon: Icon(Icons.phone), controller: _phoneController, validator: (value){}),
                            SizedBox(
                              height: 10,
                            ),
                            textform(hittext: 'E_mail', prefixIcon: Icon(Icons.email_outlined), controller: _emailController, validator: (value){
                              final bool emailValid = RegExp(
                                  r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                  .hasMatch(value!);
                              if (!emailValid) {
                                return "This is invalid email";
                              }
                              return null;
                            }),
                            SizedBox(
                              height: 10,
                            ),
                            textform(hittext: 'Password', prefixIcon: Icon(Icons.lock_outline), controller: _passwordController, validator: (value){},
                              password: true,),
                            SizedBox(
                              height: 40,
                            ),
                            BlocConsumer< AuthCubit,AuthState>(
                                listener: ( context, state) {
                                  var cubit=AuthCubit.get(context);
                                  if (state is RegisterError) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content:
                                        Text("Error while sign your account"),
                                        backgroundColor: Colors.red,
                                      ),
                                    );
                                  }
                                  if(state is RegisterSuccessfully){
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content:
                                        Text("Successfully sign your account"),
                                        backgroundColor: Colors.green,
                                      ),
                                    );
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
                                },
                                builder: ( context,  state) {
                                  return state is RegisterLoading
                                      ? const Center(
                                    child: CircularProgressIndicator(
                                      color: AppColor.mainBlack,
                                    ),
                                  ) :  GestureDetector(
                                    onTap: (){
                                      if(_forkey.currentState!.validate()){
                                        AuthCubit.get(context).signin(name: _nameController.text, phone: _phoneController.text, email: _emailController.text, password: _passwordController.text);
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
                                          "Sing Up",
                                          style: AppText.buttonTextStyle(),
                                        ),
                                      ),
                                    ),
                                  );
                                })


                          ],
                        ),
                      ),
                    )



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
