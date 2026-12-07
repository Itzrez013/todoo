import 'package:flutter/material.dart';
import 'widgets.dart';

class OnBoard1 extends StatelessWidget {
  const OnBoard1({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: OnBoardingTemplate(gif_name: 'assets/static_content/bouncy-calendar-with-marked-day-and-pencil.gif', text: '!خوش اومدی\nبا تودو، می‌تونی کاراتو برنامه ریزی کنی',button_text: 'بعدی',)
    );
  }
}


class OnBoard2 extends StatelessWidget {
  const OnBoard2({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: OnBoardingTemplate(gif_name: 'assets/static_content/bouncy-chat-with-a-support-operator-on-the-phone.gif', text: 'چند ساعت قبل کارت با خبر می‌شی',button_text: 'بعدی',)
    );
  }
}


class OnBoard3 extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
      return Scaffold(
      body: OnBoardingTemplate(gif_name: 'assets/static_content/bouncy-browser-window-with-no-internet-connection-sign-and-disconnected-plug-and-socket.gif', text: 'نیازی هم به اینترنت نداری! بریم شروع کنیم؟',button_text: 'شروع کنیم',)
    );
  }
}