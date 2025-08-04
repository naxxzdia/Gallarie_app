import 'package:flutter/material.dart';

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Flutter basic widgets',
//       home: HomeScreen(),
//     );
//   }
// }

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[200],
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          print('Press menu.');
        }, icon: Icon(Icons.menu, size: 50,)),
        title: Center(child: Text("my profile")),
        actions: [
          Icon(Icons.search, size: 40,),
          SizedBox(width: 15,),
          Icon(Icons.add_a_photo, size: 40,),
          SizedBox(width: 10,),
        ],
      ),
      body: Column(
        children: [
          Center(
            child: Text("Welcome to my app.", style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.w600,
            ),),
          ),
          //Image from url
          Image.network('https://plus.unsplash.com/premium_photo-1707353402003-effbc48c547d?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D', width: 200, height: 200,),

          //Image from static folder
          Image.asset('asset/images/profile.jpg', width: 300, height: 300,),
        ],
  
      ),
    );
  }
}



