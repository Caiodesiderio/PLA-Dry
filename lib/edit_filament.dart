import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:pla_dry/checkEditFilamente.dart';


class EditFilament extends StatefulWidget {
  const EditFilament({super.key});

  @override
  State<EditFilament> createState() => _EditFilamentState();
}

class _EditFilamentState extends State<EditFilament> {
  @override
  Color color = Colors.red;
	String type = 'PLA';

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Filament',
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        )),
        backgroundColor: Color(0xFFFF7F32),
        iconTheme: IconThemeData(
          color: Colors.white,
        ),
      ),

      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFF7F32), Color(0xFFF5B428)
            ]
          )
        ),

        child: Center(
          child: Column(
            children: [
              SizedBox(height: 40,),
              Container(
                width: 350,
                height: 600,
                decoration: BoxDecoration(
                  color: Color(0xFF2E2E30),
                  borderRadius: BorderRadius.circular(10)
                ),

                child: Column(
                  children: [
                    SizedBox(height: 30,),
                    Text('Filament 01',
                    style: TextStyle(
                      fontSize: 35,
                      color: Colors.white,
                    )),

                    SizedBox(height: 40,),
                    Text('Select a color:',
                    style: TextStyle(
                      fontSize: 25,
                      color: Colors.white,
                    )),

                    SizedBox(height: 20,),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: color,
                        padding: EdgeInsets.all(10),
                        minimumSize: Size(100, 40),
                      ),

                      onPressed: ()=> pickColor(context),

                      child: Text('Color',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                      )),
                    ),

                    SizedBox(height: 50,),
                    Text('Select a type:',
                    style: TextStyle(
                      fontSize: 25,
                      color: Colors.white,
                    )),

                    SizedBox(height: 20,),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 137, 136, 134),
                        padding: EdgeInsets.all(10),
                        minimumSize: Size(200, 40),
                      ),

                      onPressed: (){
												selectType(context);
											},

                      child: Text(type,
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                      ))
                    ),

                    SizedBox(height: 100,),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: EdgeInsets.all(10),
                        minimumSize: Size(150, 40),
                      ),

                      onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: 
                        (context) => CheckEditFilament()));
                      },

                      child: Text('Save',
                      style: TextStyle(
                        fontSize: 25,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      )),
                    )
                  ],
                )
              ),

              SizedBox(height: 40,),

              Padding(
                padding: EdgeInsets.only(top: 10),
                child: Image.asset('assets/logo_samsung.png',
                width: 100,
                height: 100,),
              )
            ],
          )
        )
      )
    );
  }

 Widget buildColorPicker() => ColorPicker(
		pickerColor: color,
		onColorChanged: (color) => setState(()=> this.color = color),
 );

  void pickColor(BuildContext context) => showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text('Pick you color'),
      content: Column(
				mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          buildColorPicker(),
          TextButton(
            child: Text('SELECT',
            style: TextStyle(
            fontSize: 20,
           )),

           onPressed: (){
             Navigator.of(context).pop();
           },
          ),
        ],
      )
    )
  );

	void selectType(BuildContext context) => showDialog(
		context: context,
		builder: (context)=> AlertDialog(
			title: Text('Select a type:',
			style: TextStyle(fontSize: 20)
			),
			content: Column(
				mainAxisSize: MainAxisSize.min,
				mainAxisAlignment: MainAxisAlignment.center,
				children: [
					ElevatedButton(
						style: ElevatedButton.styleFrom(
							backgroundColor: const Color.fromARGB(255, 139, 138, 138),
						),

						onPressed: (){
							setState(()=> type='PLA');
							Navigator.of(context).pop();
						},

						child: Text('PLA',
						style: TextStyle(
							fontSize: 20,
							color: Colors.white,
						),)
					),

					SizedBox(height: 20,),
					ElevatedButton(
						style: ElevatedButton.styleFrom(
							backgroundColor: const Color.fromARGB(255, 139, 138, 138),
						),

						onPressed: (){
							setState(()=> type='PETG');
							Navigator.of(context).pop();
						},

						child: Text('PETG',
						style: TextStyle(
							fontSize: 20,
							color: Colors.white,
						),)
					),

					SizedBox(height: 20,),
					ElevatedButton(
						style: ElevatedButton.styleFrom(
							backgroundColor: const Color.fromARGB(255, 139, 138, 138),
						),

						onPressed: (){
							setState(()=> type='ABS');
							Navigator.of(context).pop();
						},

						child: Text('ABS',
						style: TextStyle(
							fontSize: 20,
							color: Colors.white,
						),)
					),
				],
			)
		)
	);
}