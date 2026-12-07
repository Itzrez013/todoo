import 'package:flutter/material.dart';


int page_number = 1;


class OnBoardingTemplate extends StatelessWidget {
  
  final String gif_name;
  final String text;
  
  const OnBoardingTemplate({super.key, required this.gif_name,required this.text});
  
  @override
  Widget build(BuildContext context) {
    return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Image.asset(gif_name,height: 300,)),
          Text(text,style: Theme.of(context).textTheme.headlineMedium,textAlign: TextAlign.center,),
          SizedBox(height: 100,),
          IconButton(onPressed: (){}, icon: Icon(Icons.arrow_right_alt,size: 100,color:Color(0xFFFF5722))),
          Text('$page_number/3',style: Theme.of(context).textTheme.titleLarge,),
          ],
    );
  }
}