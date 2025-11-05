import 'package:flutter/material.dart';
import 'package:pla_dry/checkMonitoring.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: SetTemp(),
  ));
}

class SetTemp extends StatefulWidget {
  const SetTemp({Key? key}) : super(key: key);

  @override
  State<SetTemp> createState() => _SetTempState();
}

class _SetTempState extends State<SetTemp> {
  Duration selectedTime = const Duration(minutes: 0);
  int temperature = 50;

  // Abre dialog para editar o tempo
  void _editTimer() async {
    final hoursController =
        TextEditingController(text: selectedTime.inHours.toString());
    final minutesController = TextEditingController(
        text: selectedTime.inMinutes.remainder(60).toString());
    final secondsController = TextEditingController(
        text: selectedTime.inSeconds.remainder(60).toString());

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Definir tempo"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _timeField(hoursController, "Horas"),
            _timeField(minutesController, "Minutos"),
            _timeField(secondsController, "Segundos"),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancelar")),
          ElevatedButton(
            onPressed: () {
              setState(() {
                int h = int.tryParse(hoursController.text) ?? 0;
                int m = int.tryParse(minutesController.text) ?? 0;
                int s = int.tryParse(secondsController.text) ?? 0;
                selectedTime = Duration(hours: h, minutes: m, seconds: s);
              });
              Navigator.pop(context);
            },
            child: const Text("Salvar"),
          ),
        ],
      ),
    );
  }

  Widget _timeField(TextEditingController c, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: TextField(
        controller: c,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  // Editar temperatura
  void _editTemperature() async {
    final controller = TextEditingController(text: temperature.toString());
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Definir temperatura"),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(suffixText: "°C"),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancelar")),
          ElevatedButton(
            onPressed: () {
              setState(() {
                temperature = int.tryParse(controller.text) ?? temperature;
              });
              Navigator.pop(context);
            },
            child: const Text("Salvar"),
          ),
        ],
      ),
    );
  }

  String _formatDuration(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    final h = twoDigits(d.inHours);
    final m = twoDigits(d.inMinutes.remainder(60));
    final s = twoDigits(d.inSeconds.remainder(60));
    return "$h:$m:$s";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF2E2E30),
      appBar: AppBar(
        backgroundColor: Color(0xFF2E2E30),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "Monitoring",
          style: TextStyle(
            color: Colors.white, 
            fontWeight: FontWeight.bold,
            fontSize: 28,),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // TIMER BOX
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.orange.shade600,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Timer:",
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20,),
                      ),
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.white),
                        onPressed: _editTimer,
                      )
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    _formatDuration(selectedTime),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // TEMPERATURE BOX
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.orange.shade600,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Temperature:",
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20,),
                      ),
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.white),
                        onPressed: _editTemperature,
                      )
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "$temperature°C",
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _tempButton("-5°C", -5),
                      _tempButton("+5°C", 5),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 180,),

            // SAVE BUTTON
            SizedBox(
              width: 250,
              height: 60,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "Timer: ${_formatDuration(selectedTime)} | Temperatura: $temperature°C salvos!",
                      ),
                    ),
                  );

                  Navigator.push(context, MaterialPageRoute(builder:
                  (context)=> Checkmonitoring()));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF20AA35),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text(
                  "Save",
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 20),
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.only(top: 1),
              child: Image.asset('assets/logo_samsung.png',
              width: 160,
              height: 160,),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tempButton(String text, int delta) {
    return ElevatedButton(
      onPressed: () {
        setState(() {
          temperature += delta;
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.deepOrange,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }
}
