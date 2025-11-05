import 'package:flutter/material.dart';
import 'dart:async';
import 'home.dart';

class Splash extends StatefulWidget {
  @override
  _SplashState createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() { 
    super.initState();
    Timer(Duration(seconds: 5), (){
      Navigator.push(context, MaterialPageRoute(
        builder:(context)=>Home(),
      ));
    });
  }

  Widget build(BuildContext context){
     return Scaffold(
        body: Container(
            width: double.infinity,
            height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFF7F32), Color(0xFF000000)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),

          child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(height: 60,), 

                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                  Image.asset('assets/hot_hound.png',
                  width: 250,),

                  const SizedBox(height: 10,),
                
                  Text('Loading...', 
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),),

                  const SizedBox(height: 5,),

                  CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation(Colors.white),
                    strokeWidth: 4,
                  ),
                ],),

                Padding(padding: const EdgeInsets.only(bottom: 30),
                child: Image.asset('assets/logo_samsung.png',
                width: 140),)
              ],
          )
          
          )
        );
  }
}
