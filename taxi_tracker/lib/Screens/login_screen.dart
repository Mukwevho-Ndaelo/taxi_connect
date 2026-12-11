import 'package:flutter/material.dart';
import 'register_screen.dart';
import 'forgot_password_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.changeThemeMode});

  final Function(bool) changeThemeMode;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = new GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _phoneNumber = TextEditingController();
  final _passwordController = TextEditingController();
  bool hidePassword = true;

  @override
  Widget build(BuildContext context) {
    String loginMethod = 'Email';
    Color darkColor = Color(0xFF263238);
    final isLight = Theme.of(context).brightness == Brightness.light;
    final color  = Theme.of(context).colorScheme.primary;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 75,
        elevation: 0,
        foregroundColor: Colors.white,
        title: Row(
          children: [
            Icon(
              Icons.local_taxi_sharp,
              size: 25,
            ),
            SizedBox(width: 12,),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Taxi Connect',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
                Text('Convenient way to get transport in Ha-Mashau',style: TextStyle(fontSize: 11),)

              ],
            ),
          ],
        ),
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
          clipBehavior: Clip.antiAlias,
          child: ListView(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Center(child: CircleAvatar(
                      backgroundColor: color.withOpacity(0.15),
                      radius: 50,
                      child: Icon(Icons.local_taxi_sharp,size: 50,),

                    ),
                    ),
                  ),
                  SizedBox(height: 10,),
                  Text('Welcome Back!!',style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
                  SizedBox(height: 10,),
                  Text('Choose how you want to login in to begin your journey',style: TextStyle(fontSize: 20),),
                  SizedBox(height: 4,),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15,top: 10),
                    child: SegmentedButton<String>(
                      style: SegmentedButton.styleFrom(
                        selectedBackgroundColor: isLight ? color : darkColor,
                        selectedForegroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(10)
                        )
                      ),
                      segments: const [
                        ButtonSegment(
                          value: 'Email',
                          label: Text('Email'),
                          icon: Icon(Icons.email_outlined),
                        ),
                        ButtonSegment(
                          value: 'Phone',
                          label: Text('Phone Number'),
                          icon: Icon(Icons.call),
                        ),
                      ],
                      selected: {loginMethod},
                      onSelectionChanged: (Set<String> selection) {
                        setState(() {
                          print('Jessica');
                          loginMethod = selection.first;
                        });
                      },
                    ),
                  )

                ],
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        loginMethod == 'Email' ?
                        TextFormField(
                          style: TextStyle(
                              fontSize: 20
                          ),
                          controller: _emailController,
                          decoration: InputDecoration(
                            contentPadding: EdgeInsetsGeometry.symmetric(
                              vertical: 22,
                              horizontal: 15
                            ),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15)
                            ),
                            label: Row(
                              children: [
                                Icon(Icons.email_outlined,size: 20,),
                                SizedBox(width: 10,),
                                Text('Email (user@gmail.com)',style: TextStyle(fontSize: 20),)
                              ],
                            ),

                          ),
                          validator: (value){
                            if(value!.isEmpty || value == null)
                            {
                              return 'Please enter email';
                            }
                            if(!value.contains('@'))
                            {
                              return 'An email must contain @';
                            }
                            if(!value.endsWith('.com'))
                            {
                              return 'An email must end with .com';
                            }
                            if (RegExp(r'^[0-9]').hasMatch(value)) {
                              return 'An email cannot start with a numerical value';
                            }
                            if(value.startsWith('@'))
                            {
                              return 'An email cannot start with @';
                            }
                            return null;
                          },
                        ) : TextFormField(
                          style: TextStyle(
                              fontSize: 20
                          ),
                          controller: _phoneNumber,
                          decoration: InputDecoration(
                            contentPadding: EdgeInsetsGeometry.symmetric(
                                vertical: 22,
                                horizontal: 15
                            ),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15)
                            ),
                            label: Row(
                              children: [
                                Icon(Icons.call,size: 20,),
                                SizedBox(width: 10,),
                                Text('Phone Number',style: TextStyle(fontSize: 20),)
                              ],
                            ),
                          ),
                          validator: (value){
                            if(value!.isEmpty || value == null)
                            {
                              return 'Please Enter valid Phone Number';
                            }
                            if (!RegExp(r'^0[0-9]+$').hasMatch(value))
                            {
                              return 'Phone Number must start with 0 and contain numerical values only';
                            }
                            if(value.length >10 || value.length < 10)
                            {
                              return 'Phone number should be ten numerical values';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 20,),
                        TextFormField(
                          style: TextStyle(
                              fontSize: 20
                          ),
                          obscureText: hidePassword,
                          controller: _passwordController,
                          decoration: InputDecoration(
                              contentPadding: EdgeInsetsGeometry.symmetric(
                                  vertical: 22,
                                  horizontal: 15
                              ),
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15)
                              ),
                              label: Row(
                                children: [
                                  Icon(Icons.lock_outline,size: 20,),
                                  SizedBox(width: 10,),
                                  Text('Password (**********)',style: TextStyle(fontSize: 20),)
                                ],
                              ),
                            suffixIcon: IconButton(
                                onPressed: (){
                                  setState(() {
                                    hidePassword = !hidePassword;
                                  });
                                },
                                icon: hidePassword? 
                                    Icon(Icons.visibility_off) : Icon(Icons.visibility)
                            )
                          ),
                          validator: (value) {
                            if(value!.isEmpty || value == null)
                            {
                              return 'Enter Password';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 10,),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                              onPressed: () {
                                Navigator.push(context,
                                  MaterialPageRoute(builder: (context) {
                                    return ForgotPasswordScreen(changeThemeMode: widget.changeThemeMode,);
                                  }
                                  )
                                );
                              },
                              child: Text('Forgot Password?',
                                  style: TextStyle(color: color,fontSize: 18)
                              )
                          ),
                        ),

                        SizedBox(height: 10,),

                        SizedBox(
                          width: double.infinity,
                          height: 80,

                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isLight ? color : darkColor,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(10)
                              )
                            ),

                              onPressed: () {
                                if(_formKey.currentState!.validate())
                                  {

                                  }
                              },
                              child: Text('LOGIN',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                          ),
                        ),
                        SizedBox(height: 10,),
                        Center(
                          child: Row(
                            children: [
                              Text('Don\'t have an account?',style: TextStyle(fontSize: 20),),
                              TextButton(onPressed: (){
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) {
                                          return RegisterScreen(changeThemeMode: widget.changeThemeMode,);
                                        })
                                );
                              }, child: Text('Register',style: TextStyle(color: color,fontSize: 20),))
                            ],
                          ),
                        )
                      ],
                    )
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 60,
        color: isLight ? color : darkColor,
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
