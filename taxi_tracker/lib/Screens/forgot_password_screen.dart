import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key,required this.changeThemeMode});
  final Function(bool) changeThemeMode;
  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    final color  = Theme.of(context).colorScheme.primary;
    return Scaffold(
      appBar: AppBar(
        title: Text('Forgot Password Screen'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () { widget.changeThemeMode(isLight);},
            icon: isLight
                ?  Icon(Icons.dark_mode_sharp) : Icon(Icons.light_mode_outlined),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Card(
          elevation: 4.0,
          child: Column(),
        ),
      ),
      bottomNavigationBar: Container(
        height: 60,
        color: color,
        child: Center(
          child: Text(
            'Taxi Connect App · ${ isLight ? 'Light Mode' : 'Dark Mode'} ' ,
            style: TextStyle(color: Colors.white,fontSize: 20),
          ),
        ),
      ),
    );
  }
}
