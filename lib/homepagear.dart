import 'package:basmty/error.dart';
import 'package:basmty/loginpagear.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:local_auth/local_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class homePageAr extends StatefulWidget {
  final String name;
  final String department_name;
  homePageAr({required this.name, required this.department_name});
  @override
  _homePageArScreenState createState() => _homePageArScreenState();
}

class _homePageArScreenState extends State<homePageAr> {
  String reason = "البصمة";
  DateTime timeBackPressed = DateTime.now();
  final LocalAuthentication auth = LocalAuthentication();
  bool _isAuthenticated = false;

  Future<void> _authenticate() async {
    DateTime now = DateTime.now();

    if ((now.hour < 0 || now.hour >= 12) && (now.hour < 12 || now.hour >= 24)) {
      /////////////////////////////////////////تعديل
      Fluttertoast.showToast(
        msg:
            "يمكن استخدام البصمة بين 6-12 صباحاً أو 12-4 مساءً فقط", ////////////////////////////////////تعديل
        fontSize: 18,
      );
      return;
    }

    DateTime? lastAuthTime = await _getLastAuthTime();
    if (lastAuthTime != null &&
        DateTime.now().difference(lastAuthTime).inHours < 1) {
      /////////////////////تعديل
      Fluttertoast.showToast(
        msg: "لقد تم تسجيلك بالفعل",
        fontSize: 18,
      );
      return;
    }

    try {
      _isAuthenticated = await auth.authenticate(
        localizedReason: 'Authenticate to mark attendance',
        options: const AuthenticationOptions(
          biometricOnly: true,
        ),
      );
      if (_isAuthenticated) {
        _sendData(widget.name, widget.department_name);
      }
    } catch (e) {
      debugPrint(e as String?);
    }
  }

  Future<void> _sendData(String name, String department_name) async {
    try {
      var url = Uri.parse('http://192.168.1.20:5000/attendance');
      var response = await http.post(
        url,
        body: {'name': name, 'id': department_name},
      );

      if (response.statusCode == 200) {
        await _setLastAuthTime();

        DateTime now = DateTime.now();
        String message;
        if (now.hour >= 4 && now.hour < 5) {
          message =
              "تم تسجيلك بنجاح في تمام الساعة ${DateTime.now()}"; //////////////////تعديل
        } else if (now.hour >= 5 && now.hour < 6) {
          message =
              "تم تسجيلك بنجاح في تمام الساعة ${DateTime.now()}"; //////////////////تعديل
        } else {
          message = "تم تسجيلك بنجاح في تمام الساعة ${DateTime.now()}";
        }

        showDialog(
          context: context,
          builder: (BuildContext context) {
            return ErrorPopUp(
              errorText: 'تم',
              text: message,
            );
          },
        );
        debugPrint('Data sent successfully');
      } else {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return ErrorPopUp(
              errorText: 'خطا',
              text: "لم يتم تسجيلك بنجاح  ${DateTime.now()}",
            );
          },
        );
        debugPrint('Failed to send data');
      }
    } catch (e) {
      debugPrint('Error sending data: $e');
    }
  }

  Future<void> _setLastAuthTime() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('lastAuthTime', DateTime.now().toIso8601String());
  }

  Future<DateTime?> _getLastAuthTime() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? lastAuthTimeString = prefs.getString('lastAuthTime');
    if (lastAuthTimeString != null) {
      return DateTime.parse(lastAuthTimeString);
    }
    return null;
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
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => LoginPageAr(),
            ),
          );
          return true;
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LoginPageAr(),
                    ));
              },
              icon: const Icon(
                Icons.arrow_back,
                color: Colors.black,
              )),
          title: const Text(
            'نظام تسجيل الحضور',
            style: TextStyle(color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: const Color.fromARGB(255, 40, 95, 21),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  _authenticate();
                },
                child: const Column(
                  children: [
                    Text(
                      'اضغط هنا',
                      style: TextStyle(
                        color: Colors.green,
                        fontSize: 18,
                      ),
                    ),
                    SizedBox(height: 20),
                    Icon(
                      Icons.fingerprint,
                      size: 100,
                      color: Colors.green,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
