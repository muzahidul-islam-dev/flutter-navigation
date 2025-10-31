import 'package:flutter/material.dart';

void main(){
  runApp(const MyApplication());
}


class MyApplication extends StatelessWidget{
  const MyApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeActivity(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomeActivity extends StatelessWidget{
  const HomeActivity({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home Page', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          ElevatedButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(
              builder: (context) => Activity1("This is from name to activity 1")
            ));
          }, child: Text('Go Activity 1')),
          ElevatedButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(
              builder: (context) => Activity2("this is from name to activity 2")
            ));
          }, child: Text('Go Activity 2')),
        ],
      ),
    );
  }
}


class Activity1 extends StatelessWidget{

  String msg;

  Activity1(
      this.msg,
      {super.key}
      );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(msg, style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          ElevatedButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => Activity2('this is activity 2')));
          }, child: Text('Go Activity 2')),
        ],
      ),
    );
  }
}

class Activity2 extends StatelessWidget{
  String msg;
  Activity2(
      this.msg,
      {super.key}
      );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(msg, style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
    );
  }
}
