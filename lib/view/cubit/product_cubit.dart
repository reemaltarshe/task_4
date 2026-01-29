import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../models/product_model.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit() : super(ProductInitial());


  final List<ProductModel> _product=[];
  
 Future <void> addProduct(String name , double price) async{
   log("Loading product");
   emit(ProductLoading());
   await Future.delayed(const Duration(seconds: 4));
   _product.add(
     ProductModel(
       name: name,
       price: price,
     ),
   );
   emit(ProductLoaded(product: List.from(_product)));
    
  }
}


