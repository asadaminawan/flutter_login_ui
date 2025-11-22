import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    GlobalKey<FormState> formKey = GlobalKey();
    TextEditingController email = TextEditingController();
    TextEditingController password = TextEditingController();
    void submitForm() {
      if (formKey.currentState!.validate()) {
        // ignore: avoid_print
        print('Email ${email.text} \nPassword: ${password.text}');
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Login',
          style: TextStyle(fontSize: 28, color: Colors.white),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(12),
        child: Form(
          key: formKey,
          child: Column(
            spacing: 20.0,
            children: [
              FlutterLogo(size: 60),
              TextFormField(
                controller: email,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  label: Text('Email'),
                  hint: Text('Enter your email'),
                  prefixIcon: Icon(Icons.email_outlined),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 2.0,
                      style: BorderStyle.solid,
                    ),
                    borderRadius: BorderRadius.all(Radius.circular(40.0)),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Email cannot be empty";
                  }
                  if (!value.contains('@')) {
                    return "Please enter correct email";
                  } else {
                    return null;
                  }
                },
              ),
              TextFormField(
                controller: password,
                keyboardType: TextInputType.text,
                obscureText: true,
                decoration: InputDecoration(
                  label: Text('Password'),
                  hint: Text('Enter your password'),
                  prefixIcon: Icon(Icons.password_outlined),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 2.0,
                      style: BorderStyle.solid,
                    ),
                    borderRadius: BorderRadius.all(Radius.circular(40.0)),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Password cannot be empty";
                  }
                  if ((value.length < 8)) {
                    return "Password length must be atleast 8";
                  } else {
                    return null;
                  }
                },
              ),
              SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 40,
                child: Stack(
                  children: [
                    Positioned(
                      right: 0,
                      child: Row(
                        children: [
                          Text(
                            'Do not have any account!',
                            style: TextStyle(fontSize: 18, color: Colors.blue),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              'Signup Here',
                              style: TextStyle(
                                fontSize: 18,
                                decoration: TextDecoration.underline,
                                color: Colors.blue,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  submitForm();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  minimumSize: Size(150.0, 50),
                ),
                child: Text('Login', style: TextStyle(fontSize: 18.0)),
              ),
              SizedBox(height: 50),
              SizedBox(
                height: 100,
                child: Image(
                  fit: BoxFit.cover,
                  image: NetworkImage(
                    'https://cdn.pixabay.com/photo/2023/02/18/11/00/icon-7797704_640.png',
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
