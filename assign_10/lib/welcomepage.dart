import 'package:flutter/material.dart';
import 'package:assign_10/login.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(height: height * 0.4),
          Positioned.fill(
            child: Image.network("https://www.bing.com/ck/a?!&&p=b98a0b841fd212e2e7e7074fcc0a287becd28c8545e9d7d70f07de864fa760a0JmltdHM9MTc1ODQ5OTIwMA&ptn=3&ver=2&hsh=4&fclid=2c8875f3-8b7e-6d5d-155b-60ee8a4d6c3f&u=a1L2ltYWdlcy9zZWFyY2g_cT1pbWFnZSZpZD1GOUY5NUFFOERDQzgwRjg3MzA1QTA4RjE2NkM4MkYyMjc0MjhGMjZGJkZPUk09SVFGUkJB", fit: BoxFit.cover),
          ),
          Center(
            child: Column(
              children: [
                SizedBox(height: height * 0.4),
                Text(
                  "Welcome back",
                  style: TextStyle(
                    fontSize: 28,
                    color: Color.fromARGB(255, 255, 255, 255),
                  ),
                ),
                SizedBox(height: height * 0.015),
                Text(
                  "Enter your details",
                  style: TextStyle(
                    fontSize: 18,
                    color: Color.fromARGB(255, 255, 255, 255),
                  ),
                ),
                SizedBox(height: height * 0.4),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white,
                    minimumSize: Size(200, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Loginpage()),
                    );
                  },
                  child: Text("Next"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}