import 'package:flutter/material.dart';
import 'package:todoo/features/onboarding/screens.dart';


int page_number = 1;

class OnBoardingTemplate extends StatelessWidget {
  
  final String gif_name;
  final String text;
  final String button_text;

  const OnBoardingTemplate({super.key, required this.gif_name,required this.text,required this.button_text});
  
  @override
  Widget build(BuildContext context) {
    return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Image.asset(gif_name,height: 300,)),
          Text(text,style: Theme.of(context).textTheme.headlineMedium,textAlign: TextAlign.center,),
          SizedBox(height: 100,),
          TextButton(onPressed: (){
            if (page_number==1){
                Navigator.push(context,MaterialPageRoute(builder: (context)=>OnBoard2()));
            }
            if (page_number==2){
                Navigator.push(context,MaterialPageRoute(builder: (context)=>OnBoard3()));
            }
            page_number++;
          },  style: TextButton.styleFrom(
              foregroundColor: Colors.white,     // text/icon color
              backgroundColor: Colors.black,      // button fill
              padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 18),
              textStyle: const TextStyle(fontSize: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              )),child: Text(button_text,style: Theme.of(context).textTheme.labelLarge?.copyWith(color: Colors.white),),),
              Text('$page_number/3',style: Theme.of(context).textTheme.titleLarge,),
          ],
    );
  }
}