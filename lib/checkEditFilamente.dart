import 'package:flutter/material.dart';

class CheckEditFilament extends StatelessWidget {
  const CheckEditFilament({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Filament',
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        )),

        iconTheme: IconThemeData(
          color: Colors.white,
        ),

        backgroundColor: Color.fromARGB(255, 194, 83, 13),
      ),

      body: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Color.fromARGB(255, 194, 83, 13)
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