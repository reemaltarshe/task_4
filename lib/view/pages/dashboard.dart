import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:responsive/view/widget/product_card.dart';

import '../cubit/product_cubit.dart';
import '../widget/my_custom_drawer.dart';
import 'add_product_page.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth= MediaQuery.of(context).size.width;
    bool isWideScreen= screenWidth>600;
    int columnCount = isWideScreen ? 4 : 2;
    log(screenWidth);

    return Scaffold(
      appBar: AppBar(
        title: Text(isWideScreen ? "Desktop Mode" : "Mobile Mode" ),
        automaticallyImplyLeading: !isWideScreen,
      ),

      floatingActionButton: isWideScreen
          ? null
          : FloatingActionButton(
          onPressed: (){
            Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddProductPage()));
          },
          child: Icon(Icons.add),
      ),
      
      drawer: isWideScreen ? null : MyCustomDrawer(),
      body: Row(
        children: [
          if(isWideScreen) SizedBox(width:  250, child: MyCustomDrawer(),),

          Expanded(
              child: Container(
                color: Colors.grey[100],
               child:Column (
                  mainAxisAlignment: MainAxisAlignment.start,
                   children: [
                     if (isWideScreen)
                       Align(
                         alignment: Alignment.centerRight,
                         child: ElevatedButton.icon(
                             onPressed: (){
                           Navigator.push(
                               context,
                               MaterialPageRoute(builder: (_) => const AddProductPage()));
                             },
                             icon:const Icon(Icons.add),
                             label: const Text("Add Product"),
                             style: ElevatedButton.styleFrom(
                               backgroundColor: Colors.indigo,
                               foregroundColor: Colors.white,
                               shape: RoundedRectangleBorder(
                                 borderRadius: BorderRadius.circular(12)
                               )
                             ),
                         ),
                         ),
                     Padding(
                       padding: const EdgeInsets.all(8.0),
                       child: Text("Product Inventory" ,
                         style: TextStyle(
                         fontSize: 24,fontWeight: FontWeight.bold,
                         color: Colors.indigo[900],
                       ),),
                     ),

                     const SizedBox(height: 20,),

                  Expanded(
                      child:  BlocBuilder<ProductCubit, ProductState>(
                      builder: (context, state) {
                        if (state is ProductLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        if(state is ProductLoaded){
                          return  GridView.builder(
                              shrinkWrap: true,
                              itemCount: state.product.length,
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: columnCount,
                                crossAxisSpacing: 16,
                                mainAxisSpacing: 8,
                                childAspectRatio: 0.75,
                              ),
                              itemBuilder: (context,index){
                                return Center(
                                  child: ProductCard(
                                      product: state.product[index]),
                                );
                              }
                          );
                        }
                        return const Center(
                          child:  Text("No Product yet",
                            style:TextStyle(
                              fontSize: 20
                            ) ,),
                        );
                      },
                    )
                  )
                   ],
                 ),
               ),
              )

        ],
      ),
    );
  }
}
