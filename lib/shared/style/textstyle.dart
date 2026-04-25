import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:market/shared/style/colors.dart';

abstract class AppText{
static TextStyle basefoint({required TextStyle style}){
  return GoogleFonts.rubik(
    textStyle: style
  );
}
static titletext()=>basefoint(
    style:const TextStyle(
    fontSize: 40,
    fontWeight: FontWeight.bold,
    color: AppColor.mainBlack,
)
);
static buttonTextStyle ()=>basefoint(
  style:const TextStyle(
      fontSize: 16.0,
      fontWeight: FontWeight.bold,
      color: Colors.white
  ),
);

static subTitle ()=> basefoint(
  style:const TextStyle(
    fontSize: 16.0,
    fontWeight: FontWeight.normal,
    color: Colors.black
  ),
);

}