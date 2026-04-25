import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:market/screens/Udate%20_screen.dart';
import 'package:market/screens/change%20pass_screen.dart';
import 'package:market/screens/loginscreen.dart';
import 'package:market/shared/cubit/app_cubit.dart';
import 'package:market/shared/network/local/cache_helper/cache_helper.dart';
import 'package:market/shared/style/colors.dart';
import 'package:market/shared/style/textstyle.dart';

class profilescreen extends StatelessWidget {
  const profilescreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppCubit.get(context).getuserdata();
    return Scaffold(
      backgroundColor: Colors.white,
        appBar: AppBar(
          centerTitle: false,
          backgroundColor: AppColor.mainBlack,
          elevation: 0.0,
          title:Text(
            ' My profile',
              style: GoogleFonts.poppins(
                textStyle:
                TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              )
          ) ,
        ),
        body: BlocConsumer<AppCubit, AppState>(
        listener: (context, state) {},
    builder: (context, state){

      if (state is GetUserDataLoading) {
        return const Scaffold(
          body: Center(
            child: CircularProgressIndicator(
              color: AppColor.mainBlack,
            ),
          ),
        );
      }
      else{
        var person =AppCubit.get(context).user!;
        return SingleChildScrollView(
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            // crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Stack(
                children: [
                  Container(
                    height: 120,
                    decoration: const BoxDecoration(
                      color: AppColor.mainBlack,
                      borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(30),
                        bottomLeft: Radius.circular(30),
                      )
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child:  Padding(
                      padding: const EdgeInsets.only(top: 70),
                      child: CircleAvatar(
                        radius: 50,
                        backgroundColor: AppColor.notActiveColor,
                        backgroundImage: NetworkImage(person.data!.image!),
                      ),
                    ),
                  )
                ],
              ),

              SizedBox(
                height: 10,
              ),
              Text(person.data!.name!,
              style:GoogleFonts.radioCanada(
               textStyle: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),),

              ),

              Text(person.data!.email!,
                style:GoogleFonts.radioCanada(
                  textStyle: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.normal,
                  ),),
              ),
              SizedBox(
                height: 30,
              ),
              GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> update()));
                },
                child: ListTile(
                  leading: Icon(Icons.edit),
                  title: Text('Edit profile'),
                  trailing: Icon(Icons.arrow_forward_ios),

                ),
              ),
              ListTile(
                leading: Icon(Icons.shopping_bag),
                title: Text("Orders"),
                trailing: Icon(Icons.arrow_forward_ios),
              ),
              ListTile(
                leading: Icon(Icons.language),
                title: Text("Language"),
                trailing: Icon(Icons.arrow_forward_ios),
              ),
              GestureDetector(
                onTap: (){
                  SharedPreferencesHelper.removeData(key: "token").then((value){
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return const login();
                        },
                      )
                      ,);
                  });

                },

                child: ListTile(
                  leading: Icon(Icons.logout_outlined),
                  title: Text("log out"),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              // Row(
              //   children: [
              //     GestureDetector(
              //       onTap: (){
              //         SharedPreferencesHelper.removeData(key: "token").then((value){
              //           Navigator.pushReplacement(
              //             context,
              //             MaterialPageRoute(
              //               builder: (context) {
              //                 return const login();
              //               },
              //             )
              //             ,);
              //         });
              //
              //       },
              //       child: Container(
              //         width: 100,
              //         height: 55,
              //         decoration: BoxDecoration(
              //           color: AppColor.mainBlack,
              //           borderRadius: BorderRadius.circular(12),
              //         ),
              //         child: Center(
              //           child: Text(
              //             "log out",
              //             style: AppText.buttonTextStyle(),
              //           ),
              //         ),
              //       ),
              //     ),
              //
              //     GestureDetector(
              //       onTap: (){
              //         Navigator.push(context, MaterialPageRoute(builder: (context)=> update()));
              //
              //       },
              //       child: Container(
              //         width: 100,
              //         height: 55,
              //         decoration: BoxDecoration(
              //           color: AppColor.mainBlack,
              //           borderRadius: BorderRadius.circular(12),
              //         ),
              //         child: Center(
              //           child: Text(
              //             "Udate",
              //             style: AppText.buttonTextStyle(),
              //           ),
              //         ),
              //       ),
              //     ),
              //
              //   ],
              // ),
              SizedBox( height: 40),







            ],
          ),
        );

      }
    }

      ),


    );
  }
}
