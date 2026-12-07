import 'package:flutter/material.dart';
import 'widgets.dart';

class OnBoard1 extends StatelessWidget {
  const OnBoard1({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: OnBoardingTemplate(gif_name: 'asset/static_content/bouncy-calendar-with-marked-day-and-pencil.gif', text: '!خوش اومدی\nبا تودو، می‌تونی کاراتو برنامه ریزی کنی')
    );
  }
}


class OnBoard2 extends StatelessWidget {
  const OnBoard2({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: OnBoardingTemplate(gif_name: 'bouncy-chat-with-a-support-operator-on-the-phone.gif', text: 'فقط هم همین نیست')
    );
  }
}