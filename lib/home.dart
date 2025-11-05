import 'package:flutter/material.dart';
import 'package:pla_dry/load_filament.dart';
import 'package:pla_dry/monitoring.dart';

class Home extends StatefulWidget {
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final ButtonStyle buttonStyle = ElevatedButton.styleFrom(
    padding: EdgeInsets.symmetric(vertical: 50),
    elevation: 8,
    shadowColor: Colors.black.withOpacity(0.5), // mais alto
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16), // borda mais arredondada
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              color: Colors.black,
              child: Image.asset('assets/img_estufa.png',
              fit: BoxFit.cover)
            ),
          ),

          Expanded(
            flex: 3,
            child: Container(
              padding: EdgeInsets.all(20),
              width: double.infinity,
              color: Color(0xFFFF7F32),
              alignment: Alignment.center,
              child: Column(
                children: [
                  Text(
                    'Home',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  SizedBox(height: 60),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          style: buttonStyle.copyWith(
                            backgroundColor: WidgetStatePropertyAll(Color(0xFFFFD735)),
                          ),
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(
                              builder: (context) => LoadFilament(),
                            ));
                          },
                          child: Column(
                            children: [
                              Image.asset(
                                'assets/filament.png',
                                width: 100, // maior que antes
                                height: 100,
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Load Filament',
                                style: TextStyle(
                                  fontSize: 18, // fonte maior
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              )
                            ],
                          ),
                        ),
                      ),

                      SizedBox(width: 20), // espaço entre os botões

                      Expanded(
                        child: ElevatedButton(
                          style: buttonStyle.copyWith(
                            backgroundColor: WidgetStatePropertyAll(Color(0xFF2E2E30)),
                          ),
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: 
                            (context)=> Monitoring()));
                          },
                          child: Column(
                            children: [
                              Image.asset(
                                'assets/temp.png',
                                width: 100, // maior que antes
                                height: 100,
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Monitoring',
                                style: TextStyle(
                                  fontSize: 18, // fonte maior
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 60,),

                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Image.asset('assets/logo_samsung.png',
                    width: 140,)
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
