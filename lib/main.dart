import 'package:flutter/material.dart';
import 'login_screen.dart';   // <-- IMPORTANT

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffcfd6e0),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: const Color(0xffe9edf3),
            borderRadius: BorderRadius.circular(35),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 25,
                offset: Offset(0, 15),
              )
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('assets/logo.png', height: 90),

             // const SizedBox(height: 15),

              // const Text(
              //   "MD PRINTERS",
              //   style: TextStyle(
              //     fontSize: 22,
              //     fontWeight: FontWeight.bold,
              //     color: Color(0xff1f2b4d),
              //     letterSpacing: 1,
              //   ),
              // ),

              const SizedBox(height: 15),

              const Text(
                "प्रिंटिंग में भरोसे का नाम – MD Printers",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff1f2b4d),
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                "Track and manage print projects\nwith our solution providing App",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xff5a647a),
                ),
              ),

              const SizedBox(height: 25),

              // Circle Image
              Container(
                height: 150,
                width: 150,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xffdfe6f1),
                  image: DecorationImage(
                    image: AssetImage('assets/illustration.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // BUTTON
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 40, vertical: 15),
                decoration: BoxDecoration(
                  color: const Color(0xffe6e1eb),
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 6),
                    )
                  ],
                ),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    "Get Started",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff3b2f6d),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
