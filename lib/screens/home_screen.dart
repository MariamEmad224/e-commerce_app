import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:market/models/home_model.dart';
import 'package:market/screens/detelis_Screen.dart';
import 'package:market/screens/productscategory_screen.dart';
import 'package:market/shared/cubit/category_cubit.dart';
import 'package:market/shared/style/colors.dart';
import 'package:market/shared/style/textstyle.dart';

import '../shared/cubit/app_cubit.dart';

class homescreen extends StatefulWidget {
  const homescreen({super.key});

  @override
  State<homescreen> createState() => _homescreenState();
}

class _homescreenState extends State<homescreen> {
  @override
  Widget build(BuildContext context) {
    AppCubit.get(context).gethomedata();
    CategoryCubit.get(context).getcategorsdata();
    return Scaffold(
      backgroundColor: Colors.white,
      //   appBar: AppBar(
      //   title: Text('Home',style: AppText.titletext(),),
      //   backgroundColor: Colors.white,
      // ),
      body:  BlocConsumer<AppCubit,AppState>(
        listener:(context,state){
         print(state);
    },
    builder:(context,state) {
          var cubit=AppCubit.get(context);
      if (state is GetHomeDataLoading || cubit.homedata== null) {
        print(cubit.homedata);
        return const Center(
          child: CircularProgressIndicator(
            color: AppColor.mainBlack,
          ),
        );
      }
      else if (state is GetHomeDataError) {
        return const Center(
          child: Text(
              "Error while getting home data"
          ),
        );
      }
    else {
      return SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  keyboardType: TextInputType.none,
                  onChanged: (value){
                    cubit.searchProducts(value);
                  },
                    decoration:InputDecoration(
                      filled: true,
                      fillColor: Colors.white70,
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(60),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(60),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(60),
                      ),
                      prefixIcon: Icon(Icons.search),
                      hintText: 'search..',

                    ),

                ),
              ),
              const SizedBox(
                height: 10,
              ),
          SizedBox(
            height: 200,
            width: double.infinity,
            // child: CarouselSlider(
            //   items: cubit.homedata!.data!.banners!.map((i) {
            //     return Builder(
            //       builder: (BuildContext context) {
            //         return Image.network(i.image!);
            //       },
            //     );
            //   }).toList(),
            //   options: CarouselOptions(
            //     height: 180,
            //     viewportFraction: 0.8,
            //     initialPage: 0,
            //     enableInfiniteScroll: true,
            //     reverse: false,
            //     autoPlay: true,
            //     autoPlayInterval: const Duration(seconds: 3),
            //     autoPlayAnimationDuration:
            //     const Duration(milliseconds: 800),
            //     autoPlayCurve: Curves.fastOutSlowIn,
            //     enlargeCenterPage: true,
            //     enlargeFactor: 0.3,
            //     scrollDirection: Axis.horizontal,
            //   ),
            // ),
            child:  CarouselSlider(
              items: cubit.homedata!.data!.banners!.map((i) {
                return Builder(
                  builder: (BuildContext context) {
                    return CachedNetworkImage(
                      imageUrl: i.image!,
                      width: double.infinity,
                     // height: height * (1 / 5),
                      imageBuilder: (context, imageProvider) => Container(
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: imageProvider,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    //   placeholder: (context, url) =>
                    //   const CircularProgressIndicator(
                    //     color: AppColor.mainBlack,
                    //   ),
                    //  // errorWidget: (context, url, error) => const Icon(Icons.error),
                    );
                  },
                );
              }).toList(),
              options: CarouselOptions(
                viewportFraction: 0.8,
                initialPage: 0,
                enableInfiniteScroll: true,
                reverse: false,
                autoPlay: true,
                autoPlayInterval:const Duration(seconds: 3),
                autoPlayAnimationDuration: const Duration(milliseconds: 800),
                autoPlayCurve: Curves.easeIn,
                enlargeCenterPage: true,
                enlargeFactor: 0.3,
                scrollDirection: Axis.horizontal,
              ),
            ),
          ),
          const SizedBox(
            height: 4.0,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('categories',
              style:  GoogleFonts.rubik(
                textStyle: const TextStyle(
                  fontSize: 30,
                  color: AppColor.mainBlack,
                  fontWeight: FontWeight.bold,
                )
            ),),
          ),
          //////////////////////////////////////////////////////////////
          BlocConsumer<CategoryCubit,CategoryState>(
            listener:(context,state){
              print(state);
            },
            builder:(context,state){
              var catcubit =CategoryCubit.get(context);
              if(state is GetCategoriesLoading1){
                return const Center(
                  child: CircularProgressIndicator(
                    color: AppColor.mainBlack,
                  ),
                );
              }
              else if(state is GetCategoriesError1){
                return const Center(
                  child: Text(
                      "Error while getting home data"
                  ),
                );
              }
              else{
                return  SizedBox(
                  height: 200,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                      itemBuilder: (context,index){
                        return GestureDetector(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (_)=>productsscreen(idcat: catcubit.categoriedata!.data!.data![index].id!)));
                          },
                          child:Card(
                            clipBehavior: Clip.none,
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20.0),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                children: [
                                  Expanded(
                                    child: CircleAvatar(
                                      radius: 70,
                                      backgroundColor: Colors.white,
                                      child: Image.network(catcubit.categoriedata!.data!.data![index].image!,
                                      fit: BoxFit.contain,),
                                    ),
                                  ),
                                  Center(
                                     child: Text(
                                       catcubit.categoriedata!.data!.data![index].name!,
                                       maxLines: 2,
                                       style: GoogleFonts.labrada(
                                         textStyle: const TextStyle(
                                           fontSize: 20,
                                           color: AppColor.mainBlack,
                                           fontWeight: FontWeight.normal,
                                         )
                                       ),
                                       overflow: TextOverflow.ellipsis,
                                     ),
                                   ),


                                ],
                              ),
                            ),
                          ),
                        );
                      },
          
                      itemCount:  catcubit.categoriedata!.data!.data!.length),
                );
              }
            }),
          Padding(
            padding: const EdgeInsets.all(
            8.0),
            child: Text(
              "Top Products",
              style: GoogleFonts.rubik(
                  textStyle: const TextStyle(
                    fontSize: 30,
                    color: AppColor.mainBlack,
                    fontWeight: FontWeight.bold,
                  )
              ),
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          
           Padding(
             padding: const EdgeInsets.symmetric(horizontal: 20.0),
             child: GridView.builder(
               gridDelegate:  const SliverGridDelegateWithFixedCrossAxisCount(
                 crossAxisCount: 2,
                 crossAxisSpacing: 10,
                 mainAxisSpacing: 10,
               ),
               physics: const NeverScrollableScrollPhysics(),
               shrinkWrap: true,
                 itemBuilder: (context,index){
                   return product(cubit.filteredProducts[index]);
              //  return product(cubit.homedata!.data!.products![index]);

                 },
               itemCount:cubit.filteredProducts.length,

             ),
           ) ,
          
          
          
          
                  ],
                ),
        ),
      );


    }
        })
    );
  }
  // Widget product ( Products product){
  //   var cubit =AppCubit.get(context);
  //   return GestureDetector(
  //     onTap: (){
  //        cubit.getdetails(product.id!);
  //        Navigator.push(context,  MaterialPageRoute(builder: (_)=>deteils( idproductd: product.id!,)));
  //     },
  //     child: Card(
  //       clipBehavior: Clip.antiAlias,
  //     color: Colors.white,
  //       shape: RoundedRectangleBorder(
  //   borderRadius: BorderRadius.circular(12.0)),
  //       child: Column(
  //         //crossAxisAlignment: CrossAxisAlignment.center,
  //         //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  //         children: [
  //           Stack(
  //             children: [
  //               Image.network(
  //                 product.images![0],
  //                 fit: BoxFit.cover,
  //               ),
  //               Positioned(
  //                 top:8,
  //                 right: 8,
  //                 child: Row(
  //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                   children: [
  //                     Container(
  //                       padding: EdgeInsets.symmetric(vertical: 4),
  //                       width: 80,
  //                       decoration: BoxDecoration(
  //                           color: Colors.grey,
  //                           borderRadius: BorderRadius.circular(12)),
  //                       child: Text(
  //                         'Best seller',
  //                         textAlign: TextAlign.center,
  //                         style: TextStyle(
  //                           color: Colors.white,
  //                           fontSize: 14,
  //                           fontWeight: FontWeight.w700,
  //                         ),
  //                       ),
  //
  //                     ) ,
  //                     IconButton(
  //                       onPressed: (){
  //                         cubit.changefavoriteproduct(productid: product.id!);
  //                       },
  //                       icon: Icon(Icons.favorite),
  //                       color:cubit.favmap[product.id!]! ? Colors.red.shade400 : Colors.grey.shade500,
  //                     ),
  //                   ],
  //                 ),
  //               ),
  //             ],
  //           ),
  //           // Expanded(
  //           //   flex: 3,
  //           //   child: Row(
  //           //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           //     children: [
  //           //       Padding(
  //           //         padding: const EdgeInsets.all(8.0),
  //           //         child: Container(
  //           //           padding: EdgeInsets.symmetric(vertical: 4),
  //           //              width: 80,
  //           //             decoration: BoxDecoration(
  //           //              color: Colors.grey,
  //           //             borderRadius: BorderRadius.circular(12)),
  //           //           child: Text(
  //           //             'Best seller',
  //           //             textAlign: TextAlign.center,
  //           //             style: TextStyle(
  //           //               color: Colors.white,
  //           //               fontSize: 14,
  //           //               fontWeight: FontWeight.w700,
  //           //             ),
  //           //           ),
  //           //
  //           //         ),
  //           //       ) ,
  //           //       IconButton(
  //           //         onPressed: (){
  //           //           cubit.changefavoriteproduct(productid: product.id!);
  //           //         },
  //           //         icon: Icon(Icons.favorite),
  //           //         color:cubit.favmap[product.id!]! ? Colors.red.shade400 : Colors.grey.shade500,
  //           //       ),
  //           //     ],
  //           //   ),
  //           // ),
  //
  //           Text(
  //             product.name!,style:
  //           GoogleFonts.rubik(
  //               textStyle: const TextStyle(
  //                 fontSize: 15,
  //                 color: AppColor.mainBlack,
  //                 fontWeight: FontWeight.bold,
  //               )
  //           ),
  //             maxLines: 2,
  //             overflow: TextOverflow.ellipsis,
  //             textAlign: TextAlign.center,
  //           ),
  //           SizedBox(
  //             height: 2,
  //           ),
  //           Text(product.price!.toString()+' EGP',
  //             style:  GoogleFonts.rubik(
  //                 textStyle: const TextStyle(
  //                   fontSize: 15,
  //                   color: AppColor.mainBlack,
  //                   fontWeight: FontWeight.normal,
  //                 )
  //             ),),
  //           if(product.discount! > 0)
  //             Row(
  //               //mainAxisAlignment: MainAxisAlignment.start,
  //               children: [
  //                 Text(product.oldPrice!.toString(),style:  GoogleFonts.rubik(
  //                     textStyle: const TextStyle(
  //                       fontSize: 15,
  //                       color: AppColor.mainBlack,
  //                       fontWeight: FontWeight.normal,
  //                       decoration:TextDecoration.lineThrough,
  //                     )
  //                 ),),
  //                 SizedBox(
  //                   width: 10,
  //                 ),
  //                 Text(product.discount!.toString()+'% Off',style:
  //                 TextStyle(
  //                   color: Colors.green,
  //                   fontWeight: FontWeight.bold,
  //                   fontSize: 15,
  //                 ),)
  //               ],
  //             ),
  //           Align(
  //             alignment: Alignment.bottomRight,
  //             child: IconButton(
  //              onPressed: (){cubit.ChangeCart(id: product.id!);},
  //             icon: Icon(Icons.shopping_cart_sharp),
  //             color:cubit.cart[product.id!]! ? Colors.green : Colors.grey.shade500,
  //                  ),
  //           )
  //
  //
  //
  //         ],
  //       ),
  //     ),
  //   );
  // }

  Widget product ( Products product){
    var cubit =AppCubit.get(context);
    return GestureDetector(
      onTap: (){
        cubit.getdetails(product.id!);
        Navigator.push(context,  MaterialPageRoute(builder: (_)=>deteils( idproductd: product.id!,)));
      },
      child: Card(
        clipBehavior: Clip.none,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Column(
         // crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     Padding(
            //       padding: const EdgeInsets.all(8.0),
            //       child: Container(
            //         width: 100,
            //         decoration: BoxDecoration(
            //             color: Colors.grey,
            //             borderRadius: BorderRadius.circular(12)
            //         ),
            //         child: Text(
            //           'Best seller',
            //           textAlign: TextAlign.center,
            //           style: TextStyle(
            //             color: Colors.white,
            //             fontSize: 14,
            //             fontWeight: FontWeight.w700,
            //           ),
            //         ),
            //
            //       ),
            //     ) ,
            //     IconButton(
            //       onPressed: (){
            //         cubit.changefavoriteproduct(productid: product.id!);
            //       },
            //       icon: Icon(Icons.favorite),
            //       color:cubit.favmap[product.id!]! ? Colors.red : Colors.grey.shade500,
            //     ),
            //   ],
            // ),
            //     IconButton(
            //       onPressed: (){
            //         cubit.changefavoriteproduct(productid: product.id!);
            //       },
            //       icon: Icon(Icons.favorite),
            //       color:cubit.favmap[product.id!]! ? Colors.red : Colors.grey.shade500,
            //     ),
           Expanded(
             //flex: 9,
             child: Stack(
               children: [
                 Image.network(
                   product.images![0],
                   fit: BoxFit.contain,
                 ),
                 Align(
                   alignment: Alignment.topRight,
                   child: IconButton(
                     onPressed: (){
                       cubit.changefavoriteproduct(productid: product.id!);
                     },
                     icon:  Icon(Icons.favorite),
                     color:cubit.favmap[product.id!]! ? Colors.red : Colors.grey.shade500,
                   ),
                 )

               ],
             ),
           ),
            Text(
              product.name!,style:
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

            // Text(
            //   product.name!,style:
            // GoogleFonts.rubik(
            //     textStyle: const TextStyle(
            //       fontSize: 15,
            //       color: AppColor.mainBlack,
            //       fontWeight: FontWeight.normal,
            //     )
            // ),
            //   maxLines: 1,
            //   overflow: TextOverflow.ellipsis,
            //   textAlign: TextAlign.center,
            // ),
            // // SizedBox(
            // //   height: 4,
            // // ),
            // Text(product.price!.toString()+' EGP',
            //   style:  GoogleFonts.rubik(
            //       textStyle: const TextStyle(
            //         fontSize: 15,
            //         color: AppColor.mainBlack,
            //         fontWeight: FontWeight.normal,
            //       )
            //   ),),

            if(product.discount! > 0)
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(product.oldPrice!.toString(),style:  GoogleFonts.rubik(
                      textStyle: const TextStyle(
                        fontSize: 15,
                        color: AppColor.mainBlack,
                        fontWeight: FontWeight.normal,
                        decoration:TextDecoration.lineThrough,
                      )
                  ),),
                  SizedBox(
                    width: 40,
                  ),
                  Text(product.discount!.toString()+'% Off',style:
                  TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),)
                ],
              ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(product.price!.toString()+' EGP',
                  style:  GoogleFonts.rubik(
                      textStyle: const TextStyle(
                        fontSize: 12,
                        color: AppColor.mainBlack,
                        fontWeight: FontWeight.bold,
                      )
                  ),),
                IconButton(
                  onPressed: (){cubit.ChangeCart(id: product.id!);},
                  icon: Icon(Icons.shopping_cart_sharp),
                  color:cubit.cart[product.id!]! ? Colors.green : Colors.grey.shade500,
                )
              ],
            ),




          ],
        ),
      ),
    );

}
  }