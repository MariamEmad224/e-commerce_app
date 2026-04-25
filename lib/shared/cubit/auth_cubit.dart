

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market/shared/network/ramote/dio_helper/dio_helper.dart';
import 'package:meta/meta.dart';

import '../../models/usermodel.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());
  static AuthCubit get(context)=>BlocProvider.of(context);

  UserModel? userModel;


// login
void login({
    required String email,
  required String password,
})async{
  emit(LoginLoading());
  try{
   Response response=await DioHelper.postRequest(endPoint: 'login', data: {
     "email":email,
     "password":password
   });
   userModel=UserModel.fromJson(response.data);
   if(userModel!.status!){
     emit(LoginSuccessfully());
   }
   else{
     emit(LoginError());
   }
  }
  catch(error){
    emit(LoginError());

  }
}
//register
void signin({
  required String name,
  required String phone,
  required String email,
  required String password,
})async{
  emit(RegisterLoading());
    try{
    Response response=await DioHelper.postRequest(endPoint: 'register', data: {
      "name":name,
      "phone":phone,
      "email":email,
      "password":password,
    });
    userModel=UserModel.fromJson(response.data);
    if(userModel!.status!){
      emit(RegisterSuccessfully());
    }
    else{
      emit(RegisterError());
    }
  }
  catch(error){
    emit(RegisterError());

  }


}






}
