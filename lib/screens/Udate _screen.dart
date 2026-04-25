

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market/screens/change%20pass_screen.dart';
import 'package:market/shared/cubit/app_cubit.dart';
import 'package:market/shared/style/colors.dart';
import 'package:market/shared/style/textstyle.dart';
import 'package:market/shared/widgets/myTextform.dart';

class update extends StatefulWidget {
  const update({super.key});

  @override
  State<update> createState() => _updateState();
}

class _updateState extends State<update> {
  late TextEditingController namecontroller =TextEditingController();
  late TextEditingController emailcontroller=TextEditingController();
  late  TextEditingController phonecontroller=TextEditingController();
  @override
  Widget build(BuildContext context) {

    var cubit = AppCubit.get(context);
    namecontroller.text = cubit.user!.data!.name!;
    emailcontroller.text=cubit.user!.data!.email!;
    phonecontroller.text= cubit.user!.data!.phone!;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  height: 55,
                ),
                CircleAvatar(
                  radius: 50,
                  backgroundColor: AppColor.notActiveColor,
                  backgroundImage: NetworkImage(cubit.user!.data!.image!),
                ),
                SizedBox(
                  height: 20,
                ),
                textform(hittext: 'Name',
                  prefixIcon: Icon(Icons.person),
                  controller: namecontroller,
                  validator: (value) {

                  },
                  password: false,),
                SizedBox(
                  height: 40,
                ),

                textform(hittext: 'phone',
                  prefixIcon: Icon(Icons.phone),
                  controller: phonecontroller,
                  validator: (value) {

                  },
                  password: false,),
                SizedBox(
                  height: 40,
                ),

                textform(hittext: 'Email',
                  prefixIcon: Icon(Icons.email_outlined),
                  controller: emailcontroller,
                  validator: (value) {

                  },
                  password: false,),
                SizedBox(
                  height: 40,
                ),
                Row(
                  children: [
                    Text(" Do you want change password? ",
                      style: AppText.subTitle(),),
                    TextButton
                      (onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (_)=>change()));
                    }, child: Text('change',
                        style:TextStyle(
                          color: Colors.black,
                          fontWeight:FontWeight.bold,
                          fontSize: 20,
                        ))),
                  ],
                ),
        BlocConsumer<AppCubit, AppState>(
        listener: (context, state) {
          if(state is UpdateUserDataSuccessfully){
            Navigator.pop(context);
          }

        },
    builder: (context, state){
          var cubit =AppCubit.get(context);
          return  GestureDetector(
            onTap: (){
              if(namecontroller.text.isNotEmpty&&
              emailcontroller.text.isNotEmpty&&
              phonecontroller.text.isNotEmpty){
                cubit.update(name: namecontroller.text, phone: phonecontroller.text, email: emailcontroller.text);
              }
              else{
                Text(' Complite your data');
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
                  state is UpdateUserDataLoading?'Loading...':'Done',
                  style: AppText.buttonTextStyle(),
                ),
              ),
            ),
          );
          }


        ),






              ],

            ),
          ),
        ),
      ),
    );

  }
}
