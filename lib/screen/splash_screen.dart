// import 'package:birthbuddy/screen/new.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'home_screen.dart';
//
// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});
//
//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }
//
// class _SplashScreenState extends State<SplashScreen> {
//   @override
//   void initState() {
//     super.initState();
//     Future.delayed(const Duration(seconds: 5), () {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const Home()),
//       );
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             // Logo
//             SizedBox(
//               width: 1.sh,
//               height: 1.sh,
//               child: Image.asset(
//                 'assets/images/fawn.jpg',
//                 fit: BoxFit.cover,
//               ),
//
//             ),
//
//
//             // App name
//             // Loading indicator
//           ],
//         ),
//       ),
//     );
//   }
// }
// Destination Screen
import 'package:birthbuddy/Theme/head_color.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final String data;
  final int num;
  DetailScreen({required this.data , required this.num});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail')),
      body: Center(child:
      Column(
        children: [
          Text(data),
          Text(num as String),
        ],
      )),
    );
  }
}

class firstScreen extends StatelessWidget {
  const firstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('First Screen'),backgroundColor: AppConstant.appScendoryColor,),
      body:
      Center(
        child: ElevatedButton(


            onPressed: () {  Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(data: 'Hello from previous screen!' , num: 5,),
              ));},
            child: Text('Go to Detail')),
      ),
    );
  }
}

