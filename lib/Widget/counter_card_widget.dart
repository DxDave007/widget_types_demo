import 'package:flutter/material.dart';

class CounterCard extends StatefulWidget {
  const CounterCard({super.key});

  @override
  State<CounterCard> createState() => _CounterCardState();
}

class _CounterCardState extends State<CounterCard> {
  int _counter = 0;

  // Method เพิ่มค่า counter ทีละ1
  void _increaseCounter() {
    //อะไรที่ไม่เกี่ยวข้องให้ทำด้านนอก setState() แต่ถ้าเป็นการเปลี่ยนแปลงค่า state ให้ทำภายใน setState() เพื่อให้ widget รู้ว่ามีการเปลี่ยนแปลงและ rebuild ใหม่
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5.0,
      margin: EdgeInsets.all(16.0),
      child:Padding(
        padding: EdgeInsets.all(16.0),
        child:Column(
          children: <Widget> [
            const Text('Counter: '),
            const SizedBox(height: 10.0,),
            Text('$_counter',
            style:TextStyle(
              fontSize: 24.0,
              color:Colors.purple,
              fontWeight:FontWeight.bold,
              ),
              ),
            const SizedBox(height: 10.0,),
            ElevatedButton(
              onPressed: _increaseCounter,
              child: const Text('Increment Counter'),
            ),
          ],
        ),
      ),
    );
  }
}