import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("LOGIN", style: TextStyle(fontSize: 50),),
            TextField(),
            TextField(),
            SizedBox(
              height: 50,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(onPressed: () {  }, child: Text("Cadastro", style: TextStyle(fontSize: 25),),),
                ElevatedButton(onPressed: () {  }, child: Text("Login", style: TextStyle(fontSize: 25),),),
              ],
            )
          ],
        ),
      ),
    );
  }
}
