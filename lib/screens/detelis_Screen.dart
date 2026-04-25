
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:market/screens/cart_screen.dart';
import 'package:market/screens/home_screen.dart';
import 'package:market/shared/cubit/app_cubit.dart';
import 'package:market/shared/style/colors.dart';
import 'package:market/shared/style/textstyle.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class deteils extends StatefulWidget {
  final int idproductd;
  const deteils({super.key, required this.idproductd,});

  @override
  State<deteils> createState() => _deteilsState();
}


class _deteilsState extends State<deteils> {
  final PageController _pageController =PageController();
  @override
  void initState() {
    super.initState();

  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
  Widget build(BuildContext context) {
    AppCubit.get(context).getdetails(widget.idproductd);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.white,
     body: BlocConsumer<AppCubit,AppState>(
        listener:(context,state){
           print(state);
    },
          builder:(context,state) {
          var cubit=AppCubit.get(context);
          if (state is GetProductdetalisloading ) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppColor.mainBlack,
              ),
            );
          }
          else if (state is GetProductdetalisError) {
            return const Center(
              child: Text(
                  "Error while getting details"
              ),
            );
          }
          else{
            var item =AppCubit.get(context).details!.data!;
            return NestedScrollView(
              headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
                return[
                  SliverToBoxAdapter(
                  ),
                ];
              },
              body: Column(
                children: [
                  Expanded(
                    flex: 5,
                      child: PageView.builder(
                        scrollDirection: Axis.horizontal,
                        controller: _pageController,
                        itemCount:item.images!.length ,
                        itemBuilder: (context,index){
                          return Image.network(item.images![index]);
                        },
                      )),
                  SizedBox(
                    height: 10,
                  ),
                    if(_pageController!= null)
                    SmoothPageIndicator(
                    controller: _pageController,
                    count:item.images!.length ,
                    effect: WormEffect(
                    dotWidth: 8,
                    dotHeight: 8,
                    activeDotColor: Color(0xFF534F51),
                    dotColor: Colors.grey,
                    ),
                    ),

                  SizedBox(
                    height: 20,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Text(item.price!.toString()+' EGP',
                          style:GoogleFonts.rubik(
                            textStyle:TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.normal,
                            color: Colors.black,

                          ), )),
                    ),
                  ),
                  if(item.discount! > 0)
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(item.oldPrice!.toString(),style: TextStyle(
                            color: Colors.black,
                            decoration: TextDecoration.lineThrough,
                            fontSize: 18,

                          ),),
                          SizedBox(
                            width: 40,
                          ),
                          Text(item.discount!.toString()+'% Off',style:TextStyle(
                            color: Colors.green,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),)
                        ],
                      ),
                    ),
                  SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      item.name!,
                      style:GoogleFonts.rubik( textStyle:TextStyle(
                        fontSize: 22,
                         fontWeight: FontWeight.bold,
                        color: Colors.black,

                      ), )
                      ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  // Align(
                  //   alignment: Alignment.topLeft,
                  //   child: Padding(
                  //     padding: const EdgeInsets.all(8.0),
                  //     child: Text('description',style:GoogleFonts.rubik( textStyle:TextStyle(
                  //       fontSize: 22,
                  //       fontWeight: FontWeight.bold,
                  //       color: Colors.black,
                  //
                  //     ), )),
                  //   ),
                  // ),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Divider(
                      thickness: 2,
                      color: Colors.grey,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Text(item.description!,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                        color: Colors.grey,
                      ),
                      maxLines: 10,),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  GestureDetector(
                    onTap: (){
                       cubit.ChangeCart(id:item.id!);
                       Navigator.push(context,MaterialPageRoute(builder: (context) => CartScreen(),));
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        width: double.infinity,
                        height: 55,
                        decoration: BoxDecoration(
                          color: cubit.cart[item.id!]! ? Colors.green : Colors.grey.shade500,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Center(
                          child: Text(
                            "Add to cart",
                            style: AppText.buttonTextStyle(),
                          ),
                        ),
                      ),
                    ),
                  ),




                ],
              ),
            );
          }

    },
     ),
     // body: ,
    );
  }
}
