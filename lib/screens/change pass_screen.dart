import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market/shared/cubit/app_cubit.dart';
import 'package:market/shared/style/colors.dart';
import 'package:market/shared/style/textstyle.dart';
import 'package:market/shared/widgets/myTextform.dart';

class change extends StatefulWidget {
  const change({super.key});

  @override
  State<change> createState() => _changeState();
}

class _changeState extends State<change> {
  TextEditingController Newpassword=TextEditingController();
  TextEditingController Currentpassword=TextEditingController();
  @override
  Widget build(BuildContext context) {
    var cubit=AppCubit.get(context);
    //Currentpassword.text=cubit.currentPassword!; // to show old password

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,


      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              textform(hittext: 'currentpassword', prefixIcon:  Icon(Icons.lock_outline_rounded), controller:Currentpassword , validator: (value){
              },
                password: false,),
              textform(hittext: 'Newpassword', prefixIcon:  Icon(Icons.lock_outline_rounded), controller:Newpassword , validator: (value){
              },
                password: false,),
              BlocConsumer<AppCubit, AppState>(
                  listener: (context, state) {
                    print(state);
                    if(state is ChangeSuccessfully){
                      Navigator.pop(context);
                    }
                    else if(state is ChangeError){
                      print('error');
                    }
                  },
                  builder: (context, state){
                    return  GestureDetector(
                      onTap: (){
                        print('okkkkk');
                        if(
                        Currentpassword.text==cubit.currentPassword&&
                            Currentpassword.text.isNotEmpty&&
                        Newpassword.text.isNotEmpty
                        ){
                          print('Done');
                          cubit.change(newPass: Newpassword.text, oldPass: Currentpassword.text);
                        }
                        else{
                          Text('password error');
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
                            state is ChangeLoading?'Loading...':'Save',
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
    );
  }
}
