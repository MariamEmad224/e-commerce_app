import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market/models/category_model.dart';
import 'package:market/shared/network/ramote/dio_helper/dio_helper.dart';
import 'package:meta/meta.dart';

part 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit() : super(CategoryInitial());
  static CategoryCubit get(context)=>BlocProvider.of(context);

  // get categors data
  Categories? categoriedata;
  void getcategorsdata(){
    emit(GetCategoriesLoading1());
    DioHelper.getRequest(endPoint: 'categories',
      headers: { "lang": "en"},
    ).then((value) {
      categoriedata = Categories.fromJson(value.data);
      if (categoriedata!.status!) {
        emit(GetCategoriesSuccessfully1());
      } else {
        emit(GetCategoriesError1());
      }
    }).catchError((error) {
      emit(GetCategoriesError1());
    });

  }





}
