import 'package:flutter/material.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  String _username = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Padding(
          padding: EdgeInsets.fromLTRB(30, 100, 30, 0),
          child: Form(
            child: Expanded(
              child: Column(
                children: [
                  Text('Instagram',
                    style: TextStyle(fontSize: 50,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Schyler'),),
                  //username, Phone number, email
                  TextFormField(
                    enableSuggestions: true,
                    decoration: InputDecoration(
                      labelText: 'Phone or email address',
                    ),
                    onChanged: (new_value){
                      _username = new_value;
                    },
                  ),
                  TextFormField(
                    enableSuggestions: true,
                    decoration: InputDecoration(
                      labelText: 'Full name',
                    ),
                    onChanged: (new_value){
                      _username = new_value;
                    },
                  ),
                  TextFormField(
                    enableSuggestions: true,
                    decoration: InputDecoration(
                      labelText: 'Username',
                    ),
                    onChanged: (new_value){
                      _username = new_value;
                    },
                  ),
                  TextFormField(
                    obscureText: true,
                    enableSuggestions: false,
                    autocorrect: false,
                    decoration: InputDecoration(
                      labelText: 'Password',
                    ),
                  ),
                  SizedBox(height: 20),
                  FilledButton(
                      onPressed: (){},
                      child: Text('Sign up')),
                  SizedBox(height: 20),
                  Text('Forgot your login details? click on forgot password'),
                  InkWell(
                      child: Text('Forgot password')
                  ),
                  SizedBox(height: 20),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      const Expanded(child: Divider()),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Text(
                          "Or",
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                      ),
                      const Expanded(child: Divider()),
                    ],
                  ),

                  SizedBox(height: 20),
                  FilledButton(
                      onPressed: (){},
                      child: Row(
                          children: [
                            Icon(Icons.facebook,),
                            Text(' Login with facebook')
                          ] )),
                  SizedBox(height: 20),
                  Text('You already have an account?'),
                  InkWell(
                    child: Text('Login'),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
