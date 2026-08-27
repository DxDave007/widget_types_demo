import 'package:flutter/material.dart';

class StaticCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const StaticCard({
    required this.icon,
    required this.title,
    required this.description,
    super.key
    });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5.0,
      margin: EdgeInsets.all(3.0),
      child:Padding(
        padding: EdgeInsets.all(3.0),
        child:Column(
          children: <Widget>[
            Icon(icon, 
            size: 50.0,
            color: Colors.blue),
            const SizedBox(height: 10.0,),
            Text(title,
            style:TextStyle(
              color:Colors.black,
              fontWeight:FontWeight.bold,
              fontSize: 24.0,
              ),
              ),
              const SizedBox(height: 10.0,),
            Text(description,
            style:TextStyle(
              color:Colors.grey,
              fontSize: 18.0,
              ),
              ),
          ],
        )

      ),
      );
  }
}