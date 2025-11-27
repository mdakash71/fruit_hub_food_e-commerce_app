import 'package:flutter/material.dart';

class OrderList extends StatefulWidget {
  const OrderList({super.key});

  @override
  State<OrderList> createState() => _OrderListState();
}

class _OrderListState extends State<OrderList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     body: Column(
       children: [
         Container(
           height: 200,
           width: double.infinity,
           color: Color(0XFFFFA451),

           child:Row(
             children: [
               Container(
                 height: 10,

                 color: Colors.white,
               )
             ],
           ),
         )
       ],
     )

    );
  }
}
