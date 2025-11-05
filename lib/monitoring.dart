import 'package:flutter/material.dart';
import 'package:pla_dry/set_temp.dart';

class Monitoring extends StatefulWidget {
  const Monitoring({super.key});

  @override
  State<Monitoring> createState() => _MonitoringState();
}

class _MonitoringState extends State<Monitoring> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Monitoring',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white
          )),
          backgroundColor: Color(0xFF2E2E30),
          iconTheme: IconThemeData(
            color: Colors.white,
          ),
      ),

      body: Container(
        decoration: BoxDecoration(
          color: Color(0xFF2E2E30),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 50,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded( 
                  child: Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(10)
                  ),
                  margin: EdgeInsets.only(left: 15,),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset('assets/temp2.png',
                      width: 60, // ou o valor adequado
                      height: 60,),
                      SizedBox(height: 5,),
                      Text('32C/50C',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      )),
                    ],
                  ),
                  ),
                ),

                SizedBox(width: 10,),

                Expanded(
                  child: Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(10)
                  ),
                  margin: EdgeInsets.only(right: 15,),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset('assets/umidade.png',
                      width: 60,
                      height: 60,),
                      SizedBox(height: 5,),
                      Text('20%',
                      style: TextStyle(
                        fontSize:  20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white, 
                      ))
                    ],
                  )
                )
                )
              ],
            ),
            SizedBox(height: 30),
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 15, horizontal: 40),
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(10)
                    ),
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      children: [
                        Text('Timer:',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        )),
                        SizedBox(height: 15),
                        Text('00:00:00',
                        style: TextStyle(
                          fontSize: 40,
                          color: Colors.white,
                        ))
                      ],
                    )
                  ),
                )
              ],
            ),
            SizedBox(height: 30,),

            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(10)
                    ),
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    child: Text('Quantidade: 4', 
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ))
                  ),
                )
              ],
            ),

            SizedBox(height: 130,),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 80, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(10),
                ),
                backgroundColor: Colors.deepOrange,
              ),

              onPressed: (){
                Navigator.push(context, MaterialPageRoute(
                  builder: (context) => SetTemp()
                ));
              },

              child: Text('Alterar',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ))
            ),
            SizedBox(height: 10,),
            Padding(
              padding: EdgeInsets.only(top: 20),
              child: Image.asset('assets/logo_samsung.png',
              width: 160,
              height: 160,),
            ),
          ],
        )
      )
    );
  }
}