import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:market/screens/category_screen.dart';
import 'package:market/screens/detelis_Screen.dart';
import 'package:market/shared/cubit/app_cubit.dart';
import 'package:market/shared/style/colors.dart';
import 'package:market/shared/style/textstyle.dart';

class productsscreen extends StatefulWidget {
  final int idcat;
  const productsscreen({super.key, required this. idcat ,});

  @override
  State<productsscreen> createState() => _productsscreenState();
}

class _productsscreenState extends State<productsscreen> {


  @override
  Widget build(BuildContext context) {
    AppCubit.get(context).getprouctsfromcategory( widget.idcat);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      body: BlocConsumer< AppCubit,AppState>(
        listener: (context, state) {
          print(state);
        },
        builder:(context, state) {
          var cubit =AppCubit.get(context);

    if(state is GetProductsLoading){
      return const Center(
        child: CircularProgressIndicator(
          color: AppColor.mainBlack,
        ),
      );
    }
    else if(state is GetProductsError){
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Text(
            "There's an error while loading, try again later",
            textAlign: TextAlign.center,
          ),
        ),
      );
    }
    else {
      return  Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: GridView.builder(
          gridDelegate:  const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            mainAxisExtent: 250,
          ),
          //physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context,index){
            var product =cubit.products[index];
            return GestureDetector(
              onTap: (){
                cubit.getdetails(product.id!);
                Navigator.push(context,  MaterialPageRoute(builder: (_)=>deteils( idproductd: product.id!)));
              },
              child: Card(
                clipBehavior: Clip.none,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Stack(
                        children: [
                          Image.network(
                            product.images![0],
                            fit: BoxFit.contain,
                          ),
                          Positioned(
                              top:8,
                              right: 0,
                              child: IconButton(
                                onPressed: (){
                                  cubit.changefavoriteproduct(productid: product.id!);
                                },
                                icon:  Icon(Icons.favorite),
                                color:cubit.favmap[product.id!]! ? Colors.red : Colors.grey.shade500,
                              ))

                        ],
                      ),
                    ),
                    Text(product.name!,style:
                    GoogleFonts.rubik(
                        textStyle: const TextStyle(
                          fontSize: 15,
                          color: AppColor.mainBlack,
                          fontWeight: FontWeight.normal,
                        )
                    ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(
                      height: 4,
                    ),
                    Text(product.price!.toString()+' EGP',
                      style:  GoogleFonts.rubik(
                          textStyle: const TextStyle(
                            fontSize: 12,
                            color: AppColor.mainBlack,
                            fontWeight: FontWeight.bold,
                          )
                      ),),

                    if(product.discount! > 0)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(product.oldPrice!.toString(),style: TextStyle(
                            color: Colors.grey,
                            decoration: TextDecoration.lineThrough,
                            fontSize: 15,

                          ),),
                          SizedBox(
                            width:50,
                          ),
                          Text(product.discount!.toString()+'% Off',style:TextStyle(
                            color: Colors.green,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),)
                        ],
                      ),




                  ],
                ),
              ),
            );
          },
          itemCount: cubit.products.length,
        ),
      );
    }
    },


      ),

    );
  }
}
