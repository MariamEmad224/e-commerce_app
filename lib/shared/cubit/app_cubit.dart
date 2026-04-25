

import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market/models/category_model.dart';
import 'package:market/models/details_model.dart';
import 'package:market/models/favourites_model.dart';
import 'package:market/models/home_model.dart';
import 'package:market/models/prodcuts_model.dart';
import 'package:market/models/usermodel.dart';
import 'package:market/shared/network/local/cache_helper/cache_helper.dart';
import 'package:market/shared/network/ramote/dio_helper/dio_helper.dart';
import 'package:meta/meta.dart';

import '../../models/cart_model.dart';

part 'app_state.dart';

class AppCubit extends Cubit<AppState> {
  AppCubit() : super(AppInitial());
  static AppCubit get(context)=>BlocProvider.of(context);

// get user data
  UserModel? user;

void getuserdata(){
  emit(GetUserDataLoading());
   token=SharedPreferencesHelper.getData(key: "token");
  DioHelper.getRequest(endPoint: 'profile',
    headers: { "lang": "en"},
    token:token,
     ).then((value){
        if(value.data["status"]){
          user = UserModel.fromJson(value.data);
          emit(GetUserDataSuccessfully());
        }
        else{
          SharedPreferencesHelper.removeData(key: "token");
          emit(GetUserDataError());
        }
  }).catchError((error){

    emit(GetUserDataError());

  });
  
}
  HomeModel? homedata;
  String? token ;
  String?  currentPassword;
  Map<int , bool> favmap={};
  Map<int ,bool> cart={};

  // get home data
  List<Products> filteredProducts = [];
  List<Products> allProducts = [];
  void gethomedata(){
    emit(GetHomeDataLoading());
    DioHelper.getRequest(endPoint: "home",
      headers: { "lang": "en"},
      token:token,
    ).then((response){
      print("Response data: ${response.data}"); // Log the response
      homedata=HomeModel.fromJson(response.data);
      if(homedata?.status==true){
        allProducts = homedata!.data!.products!;
        filteredProducts = allProducts;

        // favorite map
        homedata!.data!.products!.forEach((element){
          favmap[element.id!]=element.inFavorites!;
        }
        );

        // cart map
        homedata!.data!.products!.forEach((element){
          cart[element.id!]=element.inCart!;
        }
        );
        emit(GetHomeDataSuccessful());
      }
      else{
        emit(GetHomeDataError());
      }

    }).catchError((error){
      print("Error fetching home data: $error");
      emit(GetHomeDataError());
    });

  }
  // serch

  void searchProducts(String word) {
    filteredProducts = allProducts.where((product) {
      return (product.name != null && product.name!.toLowerCase()
          .startsWith(word.toLowerCase())) ||
          (product.description != null && product.description!.toLowerCase()
              .startsWith(word.toLowerCase()));
    }).toList();
    emit(SearchDataUpdated());
  }


  // get categors data
  Categories? categoriedata;
void getcategorsdata(){
  emit(GetCategoriesLoading());
  DioHelper.getRequest(endPoint: 'categories',
    headers: { "lang": "en"},
    token: token,
  ).then((value) {
    categoriedata = Categories.fromJson(value.data);
    if (categoriedata!.status!) {
      emit(GetCategoriesSuccessfully());
    } else {
      emit(GetCategoriesError());
    }
  }).catchError((error) {
    emit(GetCategoriesError());
  });

}

// change favorite icon
void changefavoriteproduct({required int productid}){
  favmap[productid]= ! favmap[productid]!;// change direct for color
  emit(ChangeProductFavouriteSuccessfully());
  DioHelper.postRequest(endPoint: "favorites",
      data: {
      "product_id": productid,
      },
      token: token,
      headers: {
        "lang": "en",
      }).then((value) {
    if (!value.data["status"]) {
     favmap[productid] = !favmap[productid]!;
      emit(ChangeProductFavouriteError());
    }
  }).catchError((error) {
    favmap[productid] = !favmap[productid]!;
    emit(ChangeProductFavouriteError());
  });


}
// get favorite
  FavouritesModel? favomodel;
void getfavoritedata(){
  emit(GetFavoriteDataLoading());
  DioHelper.getRequest(
      endPoint: "favorites",
      token: token,
      headers: {
        "lang": "en",
      }).then((value){
    favomodel = FavouritesModel.fromJson(value.data);
        if(favomodel!.status!){
          emit(GetFavoriteDataSuccessfuly());
        }
        else{
          emit(GetFavoriteDataError());
        }
  }).catchError((error){
    emit(GetFavoriteDataError());
  });

}
// get products category
 List<ProductsModel >products=[];
void getprouctsfromcategory( int idcategory){
emit(GetProductsLoading());
DioHelper.getRequest(
    endPoint: "products",
    queryParameters:{
      'category_id': idcategory,
    } ,
    token: token,
    headers: {
      "lang": "en",
    }
 ).then((value){
   if(value.data['status']){
     products=[];
     for(var element in value.data['data']['data']){
       products.add(ProductsModel .fromJson(element));
     }
     for (var element in products) {
       favmap[element.id!]=element.inFavorites!;
     }
     emit(GetProductsSuccessfully());

   }
   else{
     emit(GetProductsError());
   }

 }).catchError((error){
   print (error);
  emit(GetProductsError());

});

}
// get details product
  ProductDetails? details;
void getdetails(int id){
  emit(GetProductdetalisloading());
  DioHelper.getRequest
    (endPoint: "products/${id}",
    headers: { "lang": "en"},
    token:token,
  ).then((response){
    details=ProductDetails.fromJson(response.data);
    if(details!.status==true){
      homedata!.data!.products!.forEach((element){
        favmap[element.id!]=element.inFavorites!;
      }
      );
      emit(GetProductdetalisSuccessfully());
    }
    else{
      emit(GetProductdetalisError());
    }

  }).catchError((error){
    print(error);
    emit(GetProductdetalisError());
  });
}
// update profile
void update ({
  required String name ,
  required String phone,
  required String email,
}){
  emit(UpdateUserDataLoading());
  DioHelper.putRequest(endPoint: 'update-profile',
      data: {
        "name":name,
        "phone":phone,
        "email":email
      },
    headers: { "lang": "en"},
    token:token,
  ).
  then((value){
    if(value.data["status"]){
      user = UserModel.fromJson(value.data);
      emit(UpdateUserDataSuccessfully());
    }
    else{
      // SharedPreferencesHelper.removeData(key: "token");
      emit((UpdateUserDataError()));
      }

  }).catchError((error){
    emit(UpdateUserDataError());
  }
  );

  


}
//change password 
void change({required String newPass,required String oldPass }){
  emit(ChangeLoading());
  DioHelper.postRequest(endPoint: 'change-password', data: {
    "current_password":oldPass,
    "new_password":newPass,
  },
    headers: { "lang": "en"},
    token:token,
  ).then((value){
    if(value.data["status"]){
      user = UserModel.fromJson(value.data);
      SharedPreferencesHelper.saveData(key: 'password', value: newPass);
      currentPassword=  SharedPreferencesHelper.getData(key: 'password');
      emit(ChangeSuccessfully());
    }
    else{
      emit(ChangeError());
    }
  }).catchError((error){
    emit(ChangeError());
  });
}
// add cart and delete
  void ChangeCart({required int id}) {
    cart[id] = !(cart[id] ?? false);
    emit(AddcartSuccessfuly());
    DioHelper.postRequest(
      endPoint: "carts",
      data: {
        "product_id": id,
      },
      token: token,
      headers: {
        "lang": "en",
      },
    ).then((value) {
      if (value.data["status"]) {
        emit(AddcartSuccessfuly());
      } else {
        emit(AddcartError());
      }
    }).catchError((error) {
      print(error);
      emit(AddcartError());
    });
  }
//get all cart
  CartModel? cartmodel;
  void cartdata() {

    emit(GetCartLoading());

    DioHelper.getRequest(
      endPoint: "carts",
      token: token,
      headers: {
        "lang": "en",
      },
    ).then((value) {
      print("Cart data: ${value.data}");
      cartmodel = CartModel.fromJson(value.data);

      if (cartmodel != null && cartmodel!.status == true) {
        emit(GetCartSuccsssfuly());
      }
      else{
        print("Error: ${cartmodel?.message}");
        emit(GetCartError());
      }
    }).catchError((error) {
      print(error);
      emit(GetCartError());
    });
  }




}
