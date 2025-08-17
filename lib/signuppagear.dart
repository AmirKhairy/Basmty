import 'package:basmty/database.dart';
import 'package:basmty/loginpagear.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';

class SignUpPageAr extends StatefulWidget {
  const SignUpPageAr({super.key});

  @override
  _SignUpPageArState createState() => _SignUpPageArState();
}

class _SignUpPageArState extends State<SignUpPageAr> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _feild1 = TextEditingController();
  final TextEditingController _feild4 = TextEditingController();
  final TextEditingController _feild5 = TextEditingController();
  final TextEditingController _feild6 = TextEditingController();

  DateTime timeBackPressed = DateTime.now();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _feild1.dispose();
    _feild4.dispose();
    _feild5.dispose();
    _feild6.dispose();
    super.dispose();
  }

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
                'تسجيل حساب جديد',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 40, 95, 21),
                ),
              ),
              const SizedBox(height: 30),
              Form(
                key: _formKey,
                child: Column(
                  children: <Widget>[
                    TextFormField(
                      keyboardType: TextInputType.name,
                      controller: _feild1,
                      decoration: InputDecoration(
                        labelText: 'الاسم',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'من فضلك أدخل إسمك';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      keyboardType: TextInputType.name,
                      controller: _feild4,
                      decoration: InputDecoration(
                        labelText: 'اسم الادارة',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'يرجي ادخال اسم الادارة التابع لها';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    TextFormField(
                      controller: _feild5,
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
                        if (value == '123456') {
                          //////////////////////////////////
                          return 'الرجاء تغيير كلمة المرور';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    TextFormField(
                      controller: _feild6,
                      decoration: InputDecoration(
                        labelText: 'تأكيد كلمة السر',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      obscureText: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'يرجى تأكيد كلمة المرور';
                        }
                        if (_feild6.text != _feild5.text) {
                          return 'ليست نفس كلمة المرور';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState?.validate() ?? false) {
                          insertUser(
                                  name: _feild1.text,
                                  department_name: _feild4.text,
                                  password: _feild5.text)
                              .then((onValue) {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LoginPageAr(),
                                ));
                          });
                        }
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
