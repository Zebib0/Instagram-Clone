import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  String _username = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Padding(
          padding: EdgeInsets.fromLTRB(30, 150, 30, 0),
          child: Form(
             child: SingleChildScrollView(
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
                      labelText: 'Phone, email address or username',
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
                      child: Text('Login')),
                  SizedBox(height: 20),
                  Text('Forgot your logn details? click on forgot passwoord'),
                  InkWell(
                      child: Text('Forgot pasword')
                  ),
                  SizedBox(height: 20),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      const Expanded(child: Divider()),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Text(
                          "Or Continue With",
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
                  Text('Dont have an account?'),
                  InkWell(
                    child: Text('Sign up'),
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
