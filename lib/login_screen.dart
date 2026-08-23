import 'package:flutter/material.dart';
import 'package:to_do_app/custom_button.dart';
import 'package:to_do_app/custom_text_form_field.dart';
import 'package:to_do_app/second_screen.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF9F9F9),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Color(0xffF9F9F9),
        title: Text(
          'Login',
          style: TextStyle(
            fontSize: 34,
            fontWeight: .w700,
            color: Color(0xff222222),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Form(
              key: formKey,
              child: Column(
                children: [
                  CustomTextFormField(
                    controller: emailController,
                    label: 'Email',
                    hintText: 'nada@gmail.com',
                    keyboardType: .emailAddress,
                    validator: (value) {
                      if (value!.isEmpty || value == null) {
                        return 'email cannot be null';
                      }
                      RegExp emailRegex = RegExp(
                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                      );

                      if (!emailRegex.hasMatch(value)) {
                        return 'Please enter a valid email';
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: 20),

                  CustomTextFormField(
                    controller: passwordController,
                    label: 'PassWord',
                    hintText: 'Enter your password',
                    keyboardType: .visiblePassword,
                    ispassword: true,
                    validator: (value) {
                      if (value!.isEmpty || value == null) {
                        return 'password cannot be null';
                      }
                      RegExp passwordRegex = RegExp(
                        r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{8,}$',
                      );
                      if (!passwordRegex.hasMatch(value)) {
                        return 'Password must be at least 8 characters and contain letters and numbers';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: .end,
              children: [
                Text(
                  'Forgot your password?',
                  style: TextStyle(fontSize: 14, color: Color(0xff222222)),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.arrow_forward, color: Colors.deepOrange),
                ),
              ],
            ),
            SizedBox(height: 32),
            CustomButton(
              text: 'Login',
              backgroundColor: Colors.deepOrange,
              onTap: () {
                if (formKey.currentState!.validate()) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SecondScreen()),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Login success'),
                      backgroundColor: Colors.green,
                      duration: Duration(seconds: 3),
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
//if (formKey.currentState!.validate()) {
                //   print('login success');
                // }
                // ScaffoldMessenger.of(context).showSnackBar(
                //   SnackBar(
                //     content: Center(child: Text('Login Success')),
                //     backgroundColor: Colors.green,
                //     duration: Duration(seconds: 2),
                //   ),
                // );
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(builder: (context) => SecondScreen()),
                // );

// validator: (value) {
                //       if (value == null || value.isEmpty) {
                //         return 'password cannot be empty';
                //       }
                //       RegExp passwordRegex = RegExp(
                //         r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{8,}$',
                //       );
                //       if (!passwordRegex.hasMatch(value)) {
                //         return 'Password must be at least 8 characters and contain letters and numbers';
                //       }
                //       return null;
                //     },
          
// validator: (value) {
          //             if (value == null || value.isEmpty) {
          //               return 'Email cannot be empty';
          //             }
          //             RegExp emailRegex = RegExp(
          //               r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
          //             );
          //             if (!emailRegex.hasMatch(value)) {
          //               return 'enter valid email';
          //             }
          //             return null;
          //           },