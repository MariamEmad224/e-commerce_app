import 'package:flutter/material.dart';

import '../style/colors.dart';

class textform extends StatefulWidget {
  final String hittext;
  final Icon prefixIcon;
  final TextEditingController controller;
  final String?Function(String?)validator;
  final bool password;

  const textform({super.key,
    required this.hittext,
    required this.prefixIcon,
    required this.controller,
    required this.validator,
    this.password = false,
  });

  @override
  State<textform> createState() => _textformState();
}

class _textformState extends State<textform> {
  bool secureText =false;
  @override
  void initState() {
    super.initState();
    secureText=widget.password;
  }
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: TextInputType.none,
      controller: widget.controller,
      validator:widget.validator,
      obscureText: secureText,
      decoration: InputDecoration(
        labelText: widget.hittext,
        labelStyle: TextStyle(
          color: AppColor.mainBlack,
        ),
        focusedBorder:OutlineInputBorder(
          borderSide: BorderSide(color: AppColor.mainBlack)
        ),
        border: const OutlineInputBorder(
          // borderSide: BorderSide(
          //   width: 1,
          //   color: AppColor.mainBlack,
          // ),
        ),
        errorBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            width: 1,
            color: Colors.red,
          ),
        ),
        // focusedBorder: const OutlineInputBorder(
        //   borderSide: BorderSide(
        //     width: 1,
        //     color: AppColor.mainBlack,
        //   ),
        // ),
        //hintText: widget.hittext,
        prefixIcon: widget.prefixIcon,
        suffixIcon: widget.password? IconButton(onPressed: (){
          setState(() {
            secureText= !secureText;
          });

        },
            icon:secureText?Icon(Icons.visibility_off_outlined):Icon(Icons.visibility_outlined)
        ):null,


      ),
    );
  }
}
