import 'package:flutter/material.dart';
import 'package:flutter_application_1/Lessons/local_storage_service.dart';
import 'package:flutter_application_1/Lessons/news_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final LocalStorageService lsservice = LocalStorageService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.wechat_outlined, size: 55),
                SizedBox(height: 20),
                Text(
                  "Hello Again!", 
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text(
                  "Please login to your account", 
                  style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                ),
            
                SizedBox(height: 40),
            
                TextFormField(
                  controller: nameController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person_outline),
                    labelText: "Username", 
                  ),
                  validator: (value) {
                    if(value==null || value.trim().isEmpty){
                      return "Username cannot be empty";
                    }
                    return null;
                  },
                ),
            
                SizedBox(height: 14),
            
                TextFormField(
                  controller: passwordController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock_outline),
                    labelText: "Password",
                  ),
                  validator: (value) {
                    if(value==null || value.trim().isEmpty){
                      return "Password cannot be empty";
                    }
                    return null;
                  },
                ),
            
                SizedBox(height: 24),
            
                ElevatedButton(
                  onPressed: (){
                    if(formKey.currentState!.validate()){
                      // Dashboard sayfasına geçiş yapılabilir.
                      lsservice.saveData(nameController.text);
                      Navigator.push(
                        context, 
                        MaterialPageRoute(
                          builder: (context) => NewsScreen()
                        ),
                      );
                    }
                  }, 
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    minimumSize: Size(double.infinity, 45),
                  ),
                  child: Text("Login", style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}