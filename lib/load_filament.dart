import 'package:flutter/material.dart';
import 'package:pla_dry/edit_filament.dart';

class LoadFilament extends StatefulWidget {
  const LoadFilament({super.key});

  @override
  State<LoadFilament> createState() => _LoadFilamentState();
}

class _LoadFilamentState extends State<LoadFilament> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Load Filament',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Color(0xFFFF7F32),
        iconTheme: IconThemeData(
          color: Colors.white,
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFF7F32),
              Color(0xFFF5B428),
            ],
          ),
        ),
        child: ListView(
          padding: EdgeInsets.all(16),
          children: [
            SizedBox(height: 40,),
            buildFilamentButton('Filament 01', 'Vermelho', 'PLA'),
            SizedBox(height: 16),
            buildFilamentButton('Filament 02', 'Azul', 'ABS'),
            SizedBox(height: 16),
            buildFilamentButton('Filament 03', 'Amarelo', 'PETG'),
            SizedBox(height: 16),
            buildFilamentButton('Filament 04', 'Verde', 'Nylon'),
            SizedBox(height: 90,),
            Padding(
              padding: EdgeInsets.only(top: 20),
              child: Image.asset('assets/logo_samsung.png',
              width: 60,
              height: 60,),
            )
          ],
        ),
      ),
    );
  }


  Widget buildFilamentButton(String name, String color, String type) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.all(12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        backgroundColor: const Color.fromARGB(125, 122, 122, 123),
      ),
      onPressed: () {
        Navigator.push(context, MaterialPageRoute(
          builder: (context) => EditFilament()
        ));
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            'assets/filamente2.png',
            width: 100,
            height: 100,
          ),
          SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                name,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                'Cor: $color',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                ),
              ),
              Text(
                'Tipo: $type',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
