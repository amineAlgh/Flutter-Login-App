import 'package:flutter/material.dart';

import 'login_page.dart';
import '../models/user.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _isAuthenticated = false;
  User? _currentUser;
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        appBar: AppBar(
          title: Center(child : Text('Bonjour sur notre application'),),
        ),
    drawer: Drawer(
      child: Column(
        children: [
          if (_isAuthenticated)
            UserAccountsDrawerHeader(
              accountName: Text(_currentUser!.name),
              accountEmail: Text(_currentUser!.email),
              currentAccountPicture: CircleAvatar(
                child: Text(_currentUser!.getInitials()),
              ),
            )
          else
            DrawerHeader(
              child: Text('MENU'),
            ),
          if (_isAuthenticated)
            ListTile(
              title: Text('Logout'),
              leading: Icon(Icons.logout),
              onTap: () {
                setState(() {
                  _isAuthenticated = false;
                  _currentUser = null;
                });
              },
            )
          else
          ListTile(
            title: Text('Login'),
            leading: Icon(Icons.login),
              onTap : () {
                Navigator.push(context,
                    MaterialPageRoute(
                        builder : (context) => Scaffold(
                          body: LoginPage(
                            onLogin: (User user) {
                              setState(() {
                                _currentUser = user;
                                _isAuthenticated = true;
                              });
                            },
                          ),
                        )
                    )
                );
                    },
            ),//FIN LISTTILE


        ],
      ),
    ),
      );


  }
}
