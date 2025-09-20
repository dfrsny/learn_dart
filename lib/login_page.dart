import 'package:flutter/material.dart';
import 'tab_bar.dart';

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Login Page')),
        body: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset('assets/images/sky.png', fit: BoxFit.cover),
            Center(
              child: Container(
                margin: EdgeInsets.only(
                  top: 100.0,
                  right: 20.0,
                  left: 20.0,
                  bottom: 100.0,
                ),
                padding: EdgeInsets.all(16.0),

                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(10.0),
                  color: Colors.white.withOpacity(0.8),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Please log in', style: TextStyle(fontSize: 24)),
                    SizedBox(height: 100),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.0),
                      child: TextField(
                        decoration: InputDecoration(
                          labelText: 'Username',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20.0),
                          ),
                          icon: Icon(Icons.person),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.0),
                      child: TextField(
                        decoration: InputDecoration(
                          labelText: 'Password',
                          hintText: 'Enter your password',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20.0),
                          ),
                          icon: Icon(Icons.lock),
                          suffixIcon: Icon(Icons.visibility),
                        ),
                        obscureText: true,
                      ),
                    ),
                    SizedBox(height: 20),
                    ButtonBarTheme(
                      data: ButtonBarThemeData(),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          TextButton(
                            style: TextButton.styleFrom(
                              foregroundColor: Colors.white,
                              backgroundColor: Colors.blue,
                            ),
                            onPressed: () {
                              // Correct way to navigate to a new screen
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => TabBarWidget(),
                                ),
                              );
                            },
                            child: Text('Login'),
                          ),
                          TextButton(
                            onPressed: () {
                              // Add registration logic here
                            },
                            child: Text('Register'),
                          ),
                        ],
                      ),
                    ),
                    ButtonBarTheme(
                      data: ButtonBarThemeData(),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          TextButton(onPressed: () {}, child: Text('Logout')),
                          TextButton(
                            onPressed: () {
                              // Add forgot password logic here
                            },
                            child: Text('Forgot Password?'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
