import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart'as http;
import 'package:restapiserver/home/model/model.dart';


class Productoncontroler extends GetxController{
  var productmodel = Productmodel().obs;

  void getproudts() async {
    var result = await http.get(Uri.parse("https://dummyjson.com/products"));
    if(result.statusCode == 200){
      productmodel.value = Productmodel.fromJson(jsonDecode(result.body));
      print(productmodel.value.total);
    }
  }

  @override
  void onInit(){
    getproudts();
    super.onInit();
  }
}
