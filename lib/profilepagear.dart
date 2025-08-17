import 'package:basmty/database.dart';
import 'package:basmty/loginpagear.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ProfilePageAr extends StatefulWidget {
  String name;

  String department_name;
  String password;
  ProfilePageAr(
      {super.key,
      required this.name,
      required this.department_name,
      required this.password});

  @override
  _ProfilePageArScreenState createState() => _ProfilePageArScreenState();
}

class _ProfilePageArScreenState extends State<ProfilePageAr> {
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
          title: const Center(
            child: Text(
              'تعديل البيانات',
              style: TextStyle(
                color: Color.fromARGB(255, 40, 95, 21),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          backgroundColor: Colors.white,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => LoginPageAr(),
                  ));
            },
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              ListTile(
                title: const Text('الاسم'),
                subtitle: Text(widget.name),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () async {
                  showNameDialog(context);
                },
              ),
              const Divider(),
              ListTile(
                title: const Text('اسم الادارة'),
                subtitle: Text(widget.department_name),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () async {
                  showDepartmentNameDialog(context);
                },
              ),
              const Divider(),
              ListTile(
                title: const Text('كلمة السر'),
                subtitle: Text(widget.password),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () async {
                  showPasswordDialog(context);
                },
              ),
              const Divider(),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }

  void showNameDialog(BuildContext context) {
    final TextEditingController nameController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('ادخل الاسم الجديد'),
          content: TextField(
            controller: nameController,
            decoration: const InputDecoration(hintText: "ادخل الاسم الجديد"),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('اغلاق'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('تاكيد'),
              onPressed: () {
                updateName(newName: nameController.text, id: 1).then((onValue) {
                  setState(() {
                    widget.name = nameController.text;
                    getAllDatabase().then((onValue) {
                      users = onValue;
                    });
                  });
                });
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void showDepartmentNameDialog(BuildContext context) {
    final TextEditingController department_namecontroller =
        TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("ادخل اسم الادارة الجديد"),
          content: TextField(
            controller: department_namecontroller,
            decoration:
                const InputDecoration(hintText: "ادخل اسم الادارة الجديد"),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('اغلاق'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('تاكيد'),
              onPressed: () {
                updateDepartment_name(
                        new_department_name: department_namecontroller.text,
                        id: 1)
                    .then((onValue) {
                  setState(() {
                    widget.department_name = department_namecontroller.text;
                    getAllDatabase().then((onValue) {
                      users = onValue;
                    });
                  });
                });
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void showPasswordDialog(BuildContext context) {
    final TextEditingController passwordController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("ادخل كلمة السر الجديدة"),
          content: TextField(
            controller: passwordController,
            decoration:
                const InputDecoration(hintText: "ادخل كلمة السر الجديدة"),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('اغلاق'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('تاكيد'),
              onPressed: () {
                updatePassword(newPassword: passwordController.text, id: 1)
                    .then((onValue) {
                  setState(() {
                    widget.password = passwordController.text;
                    getAllDatabase().then((onValue) {
                      users = onValue;
                    });
                  });
                });
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}
