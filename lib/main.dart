import 'package:basmty/database.dart';
import 'package:basmty/homepagear.dart';
import 'package:flutter/material.dart';
import 'package:basmty/loginpagear.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await createDatabase();

  runApp(
    MyApp(),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fingerprint Login',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: FutureBuilder<bool>(
        future: hasExistingAccount(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            );
          } else if (snapshot.hasData && snapshot.data == true) {
            return FutureBuilder<Map<String, String>>(
              future: _fetchUserData(),
              builder: (context, userSnapshot) {
                if (userSnapshot.connectionState == ConnectionState.waiting) {
                  return Scaffold(
                    body: Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                } else if (userSnapshot.hasError) {
                  return Scaffold(
                    body: Center(
                      child: Text('Error: ${userSnapshot.error}'),
                    ),
                  );
                } else if (userSnapshot.hasData) {
                  final userData = userSnapshot.data!;
                  return homePageAr(
                    name: userData['name']!,
                    department_name: userData['department_name']!,
                  );
                } else {
                  return LoginPageAr();
                }
              },
            );
          } else {
            return LoginPageAr();
          }
        },
      ),
      debugShowCheckedModeBanner: false,
    );
  }

  Future<Map<String, String>> _fetchUserData() async {
    try {
      List<Map> users = await getAllDatabase();
      if (users.isNotEmpty) {
        var user = users.first;
        return {
          'name': user['name'] as String? ?? '',
          'department_name': user['department_name'] as String? ?? '',
        };
      } else {
        return {};
      }
    } catch (e) {
      print('Error fetching user data: $e');
      return {};
    }
  }
}
