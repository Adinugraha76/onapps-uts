//Login Screen
import 'package:flutter/material.dart';
import '../utils/validator.dart';
import '../widgets/custom_textfield.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  String email = '';
  String password = '';
  bool isLoading = false;
  bool isPasswordVisible = false;

  void login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    await Future.delayed(Duration(seconds: 2));

    if (email == 'admin@gmail.com' && password == 'Admin123') {
      setState(() => isLoading = false);

      // POPUP BERHASIL
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Sukses"),
          content: Text("Login Berhasil!"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // tutup popup

                Navigator.pushReplacementNamed(
                  context,
                  '/dashboard',
                  arguments: email,
                );
              },
              child: Text("OK"),
            ),
          ],
        ),
      );
    } else {
      setState(() => isLoading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Login gagal, password dan email yang anda masukkan salah!',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color.fromARGB(255, 243, 142, 33),
              const Color.fromARGB(255, 255, 224, 68),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Card(
                elevation: 10,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.apps,
                          size: 60,
                          color: const Color.fromARGB(255, 0, 0, 0),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'ONAPPS',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 20),

                        CustomTextField(
                          label: 'Email',
                          validator: Validator.email,
                          onChanged: (v) => email = v,
                        ),

                        SizedBox(height: 16),

                        CustomTextField(
                          label: 'Password',
                          obscure: !isPasswordVisible,
                          validator: Validator.password,
                          onChanged: (v) => password = v,
                          suffix: IconButton(
                            icon: Icon(
                              isPasswordVisible
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                            onPressed: () => setState(
                              () => isPasswordVisible = !isPasswordVisible,
                            ),
                          ),
                        ),

                        SizedBox(height: 20),

                        isLoading
                            ? CircularProgressIndicator()
                            : SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: login,
                                  child: Text('Login'),
                                ),
                              ),

                        TextButton(
                          onPressed: () =>
                              Navigator.pushNamed(context, '/forgot'),
                          child: Text('Lupa Password?'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
