import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../model/model.dart';
import '../producate_controller/producate_controller.dart';
import '../productandetesl/productandetesl.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  @override
  Widget build(BuildContext context) {
    Productoncontroler productoncontroler= Productoncontroler();

    return Scaffold(
      appBar: AppBar(title: const Text("Products"), centerTitle: true),
         body: Obx(() {

           var data = productoncontroler.productmodel.value;

      if (data.products == null) {
        return Center(child: CircularProgressIndicator());
      }

      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child:

          Padding(
            padding: const EdgeInsets.all(16),
              child: InkWell(
                  onTap: () {
                    Get.to(() => ProductDetailsScreen(
                      product: productoncontroler.productmodel.value.products![0],

                      //product: productoncontroler.productmodel.products![0]??'',

                    ));
                  },


              child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        data.products![0].thumbnail ?? "",
                        height: 100,
                        width: 100,
                        fit: BoxFit.cover,
                      ),
                    ),

                    SizedBox(width: 16),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            data.products![0].title ?? "",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 6),

                          Text(
                            data.products![0].brand ?? "",
                            style: TextStyle(fontSize: 14, color: Colors.grey),
                          ),

                          SizedBox(height: 10),

                          Row(
                            children: [
                              Text(
                                "\$${data.products![0].price}",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),

                              Spacer(),

                              Icon(Icons.star, color: Colors.orange, size: 18),
                              Text("${data.products![0].rating}"),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      );
    }),


    );

  }
}
