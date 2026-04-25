import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market/screens/detelis_Screen.dart';
import 'package:market/shared/cubit/app_cubit.dart';
import 'package:market/shared/style/colors.dart';

class favoritescreen extends StatefulWidget {
  const favoritescreen({super.key});

  @override
  State<favoritescreen> createState() => _favoritescreenState();
}

class _favoritescreenState extends State<favoritescreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    AppCubit.get(context).getfavoritedata();

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: Colors.white,
        elevation: 0.0,
        title:Text(
          'favorites',
          style: TextStyle(
            color: AppColor.mainBlack,
          ),
        ) ,
      ),
      backgroundColor: Colors.white,
      body:BlocConsumer<AppCubit, AppState>(
          listener: (context, state) {
            print(state);
            if(state is ChangeProductFavouriteSuccessfully){
              AppCubit.get(context).getfavoritedata();
            }
          },
           builder:(context, state) {
            var cubit = AppCubit.get(context);
          if(state is GetFavoriteDataLoading || cubit.favomodel == null){
            return const Center(
            child: CircularProgressIndicator(
              color: AppColor.mainBlack,
            ),
            );
          }
          else if(state is GetFavoriteDataError){
            return const Center(
              child:  const Text('error while getting data'),
            );
          }
          else{
            return SafeArea(
              child: ListView.separated(
                separatorBuilder: (context,index){
                    return const SizedBox(
                      height: 8);
                  },
                itemCount: cubit.favomodel!.data!.data!.length,
                itemBuilder: (context,index){
                  var favproduct =cubit.favomodel!.data!.data![index].product!;
                  return Padding(
                    padding: const EdgeInsets.all(8),
                        child:GestureDetector(
                          onTap: (){
                            cubit.getdetails(favproduct.id!);
                            Navigator.push(context,  MaterialPageRoute(builder: (_)=>deteils( idproductd:favproduct.id!,)));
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
                                        favproduct.image!,
                                        fit: BoxFit.contain,),
                                    )),
                                Expanded(
                                  flex: 2,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(favproduct.name!,
                                        style: const TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                          
                                        ),
                                        maxLines: 1,),
                                      Text(favproduct.description!,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.normal,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        maxLines: 2,
                                      ),
                                      Align(
                                        alignment: Alignment.bottomLeft,
                                        child: Text(favproduct.price!.toString(),
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      if(favproduct.discount! > 0)
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            Text(favproduct.oldPrice!.toString(),
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.black,
                                                decoration: TextDecoration.lineThrough,
                          
                                              ),),
                                            SizedBox(
                                              width: 40,
                                            ),
                                            Text(favproduct.discount!.toString() + '% Off',
                                              style: TextStyle(
                                                fontSize: 15,
                                                color: Colors.green,
                                                fontWeight: FontWeight.bold
                                              ),)
                                          ],
                                        ),
                          
                                    ],
                          
                                  ),
                                ),
                                IconButton(onPressed: (){
                                  cubit.changefavoriteproduct(productid: favproduct.id!);
                                }, icon: Icon(Icons.clear,
                                color: Colors.grey,))
                          
                              ],
                            ),
                                            ),
                        ),
                  );
                      },),
            );
          }
    }
      ),
    );
  }
}
