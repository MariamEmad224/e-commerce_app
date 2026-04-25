import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:market/screens/detelis_Screen.dart';
import 'package:market/shared/cubit/app_cubit.dart';
import 'package:market/shared/style/colors.dart';
import 'package:market/shared/style/textstyle.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  void initState() {
    super.initState();
    AppCubit.get(context).cartdata();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'My Cart',
           style: GoogleFonts.rubik(
        textStyle:
        TextStyle(
        fontSize: 30,
          fontWeight: FontWeight.bold,
          color: AppColor.mainBlack,
        ),
      ),
        ),
      ),
      body: BlocConsumer<AppCubit, AppState>(
          listener: (context, state) {
            if(state is AddcartSuccessfuly){
              AppCubit.get(context).cartdata();
            }
            print(state);
          },
          builder: (context, state) {
            var cubit = AppCubit.get(context);
            if (state is GetCartLoading ) {
              return const Center(
                child: CircularProgressIndicator(
                  color: AppColor.mainBlack,
                ),
              );
            }
            else if (state is GetCartError) {
              return const Center(
                child: Text('Error while getting cart data'),
              );
            }

            else {
              return Column(
                
                children: [
                  Expanded(
                    child: ListView.separated(
                      separatorBuilder: (context, index) {
                        return const SizedBox(height: 20.0);
                      },
                      itemCount: cubit.cartmodel?.data?.cartItems?.length ?? 0,
                      itemBuilder: (context, index) {
                        var product = cubit.cartmodel!.data!.cartItems![index].product!;
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: GestureDetector(
                            onTap: (){
                              cubit.getdetails(product.id!);
                              Navigator.push(context,  MaterialPageRoute(builder: (_)=>deteils( idproductd:product.id!,)));
                            },
                            child: Card(
                              shadowColor: Colors.white70,
                              color: Colors.white,
                              clipBehavior: Clip.antiAlias,
                              borderOnForeground: false,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  Expanded(
                                    flex: 1,
                                    child: Container(
                                      color: Colors.white,
                                      child: Image.network(
                                        product.image!,
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          product.name!,
                                          style: const TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        Text(
                                          product.description!,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.normal,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          maxLines: 3,
                                        ),
                                        Text(
                                          '${ product.price!.toString()} EGP',
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        if ( product.discount! > 0)
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              Text(
                                                '${ product.oldPrice!.toString()} EGP',
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.black,
                                                  decoration: TextDecoration.lineThrough,
                                                ),
                                              ),
                                              const SizedBox(width: 10),
                                              Text(
                                                '${product.discount.toString()}% Off',
                                                style:  const TextStyle(
                                                    fontSize: 15,
                                                    color: Colors.green,
                                                    fontWeight: FontWeight.bold
                                                ),
                                              ),
                                            ],
                                          ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      cubit.ChangeCart(id: product.id!);
                                    },
                                    icon: const Icon(Icons.clear),
                                    color: Colors.black,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      width: double.infinity,
                      height: 55,
                      decoration: BoxDecoration(
                        color:  Colors.green ,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Center(
                        child: Text(
                          'Total: ${cubit.cartmodel?.data?.total!.toString() }  EGP     >',
                          style: AppText.buttonTextStyle(),
                        ),
                      ),
                    ),
                  )
                ],
              );
            }



          }
      ),
    );
  }
}
