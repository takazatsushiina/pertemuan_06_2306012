import 'package:flutter/material.dart';
import 'home.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  _LoginPageState createState()=> _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

final _formKey = GlobalKey<FormState>();
final TextEditingController usernameController = TextEditingController();
final TextEditingController passwordController = TextEditingController();

void login(){
if (_formKey.currentState!.validate()) {
  String username = usernameController.text;
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text("selamat datang! $username")));
  Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage(username: username)),
  );
}

}

@override
Widget build(BuildContext context){
  return Scaffold(
    appBar: AppBar(
      title: Text('Halaman Login'),
      backgroundColor: Colors.cyanAccent,
    ),
    body: Padding(
      padding: EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            TextFormField(
              controller: usernameController,
              decoration: InputDecoration(
                labelText: "username",
                border: OutlineInputBorder()
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Username Wajib diisi!!!";
                }
                if (value.length < 6) {
                  return 'Minimal 6 karakter';
                }
                return null;
              },
            ),
            
            TextFormField(
              controller: passwordController,
              decoration: InputDecoration(
                labelText: "password",
                border: OutlineInputBorder()
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                return 'Password tidak boleh kosong';
                }
                if (value.length < 6) {
                  return 'Minimal 6 karakter';
                }
                return null;
              },
            ),
            SizedBox(height: 15,),
            ElevatedButton(
              onPressed: login,
              child: const Text("simpan"))
          ],
        ),
      ),
      ),
  );
}

}
 
