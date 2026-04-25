// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:market/screens/productscategory_screen.dart';
// import 'package:market/shared/cubit/app_cubit.dart';
// import 'package:market/shared/style/colors.dart';
// import 'package:market/shared/style/textstyle.dart';
//
// class categoryscreen extends StatelessWidget {
//   const categoryscreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     AppCubit.get(context).getcategorsdata();
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: Text(
//           'Categories',style: AppText.titletext(),
//         ),
//         backgroundColor: Colors.white,
//       ),
//       body:BlocConsumer<AppCubit, AppState>(
//     listener: (context, state) {},
//         builder:(context, state) {
//       var catcubit =AppCubit.get(context);
//           if(state is GetCategoriesLoading){
//             return const Center(
//               child: CircularProgressIndicator(
//                 color: AppColor.mainBlack,
//               ),
//             );
//           }
//           else if(state is GetCategoriesError){
//             return const Center(
//               child: Text(
//                   "Error while getting home data"
//               ),
//             );
//           }
//           else{
//             return SafeArea(
//               child: GridView.builder(
//                   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2,
//                 crossAxisSpacing: 10,
//                 mainAxisSpacing: 10,
//               ),
//
//                   itemCount: catcubit.categoriedata!.data!.data!.length,
//                   itemBuilder: (context,index){
//                     return GestureDetector(
//                       onTap: (){
//                       // AppCubit.get(context).getprouctsfromcategory(idcategory: catcubit.categoriedata!.data!.data![index].id!);
//                         Navigator.push(context, MaterialPageRoute(builder: (_)=>productsscreen(idcat: catcubit.categoriedata!.data!.data![index].id!)));
//                       },
//                       child: Card(
//                         child: Column(
//                           children: [
//                             Expanded(
//                               child: CachedNetworkImage(
//                                 imageUrl: catcubit.categoriedata!.data!.data![index].image!,
//                                 width: double.infinity,
//                                 imageBuilder: (context, imageProvider) => Container(
//                                   decoration: BoxDecoration(
//                                     image: DecorationImage(
//                                       image: imageProvider,
//                                       fit: BoxFit.cover,
//                                     ),
//                                   ),
//                                 ),
//                                 placeholder: (context, url) =>
//                                 const LinearProgressIndicator(
//                                   color: AppColor.mainBlack,
//                                 ),
//                                 errorWidget: (context, url, error) =>
//                                 const Icon(Icons.error),
//                               ),
//                             ),
//                             Text(
//                               catcubit.categoriedata!.data!.data![index].name!,
//                               maxLines: 2,
//                               style: AppText.subTitle(),
//                               textAlign: TextAlign.center,
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   }),
//             );
//
//           }
//
//         } ,
//       )
//
//     );
//
//
//
//   }
// }
