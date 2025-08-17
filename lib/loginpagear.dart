import 'package:basmty/database.dart';
import 'package:basmty/error.dart';
import 'package:basmty/homepagear.dart';
import 'package:basmty/profilepagear.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'signuppagear.dart';

class LoginPageAr extends StatefulWidget {
  LoginPageAr({super.key});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPageAr> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _namecontroller = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    createDatabase();
  }

  Future<void> handleLogin() async {
    if (_formKey.currentState?.validate() ?? false) {
      bool userFound = false;
      List<Map> users = await getAllDatabase();
      for (var user in users) {
        if (user['name'] == _namecontroller.text &&
            user['password'] == _passwordController.text) {
          userFound = true;
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => homePageAr(
                name: user['name'],
                department_name: user['department_name'],
              ),
            ),
          );
          break;
        }
        if (_namecontroller.text == 'admin' &&
            _passwordController.text == '123456') {
          userFound = true;

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProfilePageAr(
                name: user['name'],
                department_name: user['department_name'],
                password: user['password'],
              ),
            ),
          );
          break;
        }
      }
      if (!userFound) {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return const ErrorPopUp(
              errorText: 'خطأ',
              text: "الاسم او كلمة السر غير صحيحة",
            );
          },
        );
      }
    }
  }

  @override
  void dispose() {
    _namecontroller.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  DateTime timeBackPressed = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        final difference = DateTime.now().difference(timeBackPressed);
        final isExitWarning = difference >= Duration(seconds: 2);
        timeBackPressed = DateTime.now();
        if (isExitWarning) {
          final message = 'اضغط مره اخري للخروج';
          Fluttertoast.showToast(msg: message, fontSize: 18);
          return false;
        } else {
          Fluttertoast.cancel();
          SystemNavigator.pop();
          return true;
        }
      },
      child: Scaffold(
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const SizedBox(height: 80),
              const Text(
                'نظام تسجيل الحضور',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 40, 95, 21),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'تسجيل الدخول',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 40, 95, 21),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'أدخل اسمك وكلمة المرور لتسجيل الدخول الي هذا التطبيق',
                style: TextStyle(
                  fontSize: 14,
                  color: Color.fromARGB(255, 40, 95, 21),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              Form(
                key: _formKey,
                child: Column(
                  children: <Widget>[
                    TextFormField(
                      controller: _namecontroller,
                      decoration: InputDecoration(
                        labelText: 'الاسم',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'رجاءا أدخل اسمك';
                        }

                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: _passwordController,
                      decoration: InputDecoration(
                        labelText: 'كلمة السر',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      obscureText: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'من فضلك أدخل رقمك السري';
                        }
                        if (value.length < 6) {
                          return 'الرقم السري يجب الا يقل عن 6 احرف على الاقل';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        handleLogin();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 40, 95, 21),
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: const Text(
                        'تسجيل الدخول',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'أو',
                style: TextStyle(
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () async {
                  bool hasAccount = await hasExistingAccount();
                  if (!hasAccount) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SignUpPageAr(),
                      ),
                    );
                  } else {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return const ErrorPopUp(
                          errorText: 'خطأ',
                          text: "هذا الجهاذ لديه حساب بالفعل",
                        );
                      },
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 238, 238, 238),
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text(
                  'تسجيل حساب جديد',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'بالنقر على "متابعة"، فإنك توافق على شروط الخدمة وسياسة الخصوصية الخاصة بنا',
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 12,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
