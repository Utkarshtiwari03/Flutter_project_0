import 'package:flutter/material.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _CartPageState();
  }
}

class _CartPageState extends State<CartPage>{
  TextEditingController controller=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
            controller: controller,
            decoration: InputDecoration(
                border: OutlineInputBorder()
            ),
            onEditingComplete:(){
              setState(() {

              },);
    }
        ),
        Text(controller.text)
      ],
    );
  }

}