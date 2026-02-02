import 'package:flutter/material.dart';

class ErrorView extends StatefulWidget{
  const ErrorView({super.key});


@override
State<ErrorView> createState() => ErrorViewState();
  
}

class ErrorViewState extends State<ErrorView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: ,
      appBar: AppBar(
        title: Text("Error"),
        leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back)),
        
      ),
      body: const Center(child: Text("Route is not exist"),),
    );
  }
  
}