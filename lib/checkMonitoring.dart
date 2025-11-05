import 'package:flutter/material.dart';

class Checkmonitoring extends StatelessWidget {
  const Checkmonitoring({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Monitoring',
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        )),

        iconTheme: IconThemeData(
          color: Colors.white,
        ),

        backgroundColor: Color(0xFF2E2E30),
      ),

      body: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Color(0xFF2E2E30)
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Alterações feitas com sucesso!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 35,
              color: Colors.white
            )),

            SizedBox(height: 5,),

            Image.asset('assets/check.png',
            width: 150,
            height: 150,)
          ],
        )
      )
    );
  }
}