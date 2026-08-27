import 'package:flutter/material.dart';
import 'widget/counter_card_widget.dart';
import 'widget/rectangle_area.dart';
import 'widget/static_card_widget.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stateless vs Stateful Demo'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(10.0),
        child:Center(
          child:Column(
            children: <Widget>[
              //rectangle area card
              RectangleArea(),
              //Static Card 1
              const StaticCard(
                icon: Icons.info_outline,
                title: 'Stateless Widget Example',
                description: 'This card displays static information. Its content does not change after it is built.',
              ),
              Divider(
                height: 60.0,
                thickness: 2.0,
                indent: 3.0,
                color: Colors.grey,
              ),
              //counter card
              CounterCard(),
              Divider(
                height: 60.0,
                thickness: 2.0,
                indent: 3.0,
                color: Colors.grey,
              ),
              //Static Card 2
              const StaticCard(
                icon: Icons.lightbulb_outline,
                title: 'Another Static Card',
                description: 'Even if the app rebuilds, this card will not change unless its parent provides new data.',
                ),
            ],
          )
        ),
      ),
    );
  }
}