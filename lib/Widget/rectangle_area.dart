import 'package:flutter/material.dart';

import '../classes/rectangle_class.dart';

class RectangleArea extends StatefulWidget {
  const RectangleArea({super.key});

  @override
  State<RectangleArea> createState() => _RectangleAreaState();
}

class _RectangleAreaState extends State<RectangleArea> {
  //Textfield
  final TextEditingController _widthController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();

  //ตัวแปรสถานะ
  double _result = 0.0;
  String _err_mag = '';

  //Method คำนวณพื้นที่สี่เหลี่ยม
  void _calculateRectangleArea() {
    setState(() {
      _err_mag = '';
      try {
        //แปลงค่าจาก string เป็น double
        double widthValue = double.parse(_widthController.text);
        double heightValue = double.parse(_heightController.text);
        RectangleShape rectangleShape = RectangleShape(widthValue, heightValue);
        _result = rectangleShape.area();
      } catch (e) {
        _err_mag = 'ERROR: '+ e.toString();
        _result = 0.0;
      }
      
    });
    
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5.0,
      margin: EdgeInsets.all(16.0),
      child:Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            TextField(
              controller:_widthController,
              keyboardType: TextInputType.numberWithOptions(),
              decoration:InputDecoration(
                label:const Text('Width: '),
              ),
            ),
            const SizedBox(height: 10.0,),
            TextField(
              controller:_heightController,
              keyboardType: TextInputType.numberWithOptions(),
              decoration:InputDecoration(
                label:const Text('Height: '),
              ),
            ),
            const SizedBox(height: 10.0,),
            ElevatedButton(onPressed: _calculateRectangleArea, 
            child: const Text('Calculate')
            ),
            const SizedBox(height: 10.0,),
            Text('Area: $_result',
            style:TextStyle(
              fontSize: 36.0,
              color:Colors.green,
              fontWeight:FontWeight.bold,
              ),
              ),
            const SizedBox(height: 10.0,),
            Text(_err_mag,
            style:TextStyle(
              color:Colors.red,
              ),
            )
          ],
        ),
      ),
    );
  }
}