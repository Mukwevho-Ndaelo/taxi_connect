import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key,required this.changeThemeMode});

  final Function(bool) changeThemeMode;

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _formKey = new GlobalKey<FormState>();
  final _fullName = TextEditingController();
  final _phoneNumber = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPassword = TextEditingController();
  bool hidePassword = true;
  @override
  Widget build(BuildContext context) {
    Color darkColor = Color(0xFF263238);
    final isLight = Theme.of(context).brightness == Brightness.light;
    final color  = Theme.of(context).colorScheme.primary;
    return Scaffold(
      appBar: AppBar(
        title: Text('Register Screen '),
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
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 4.0,
          child: ListView(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: CircleAvatar(
                        backgroundColor: color.withOpacity(0.15),
                        radius: 50,
                        child: Icon(Icons.person_add_alt,size: 50,),
                      ),
                    ),
                  ),
                  SizedBox(height: 10,),
                  Text('Create Account',style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
                  SizedBox(height: 10,),
                  Text('Register to get started with your journey in a reliable way',style: TextStyle(fontSize: 20),),
                  SizedBox(height: 4,)
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Form(
                  key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Full Name',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                        SizedBox(height: 5,),
                        TextFormField(
                          style: TextStyle(
                            fontSize: 20
                          ),
                          controller: _fullName,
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
                                Icon(Icons.person,size: 20,),
                                SizedBox(width: 10,),
                                Text('Full Name',style: TextStyle(fontSize: 20),)
                              ],
                            ),
                          ),
                          validator: (value){
                            if(value!.contains(r'^[0-9]'))
                              {
                                return 'Name cannot include numerical values';
                              }
                            if(value.isEmpty || value == null)
                              {
                                return 'Please enter valid full name';
                              }
                            return null;
                          },
                        ),
                        SizedBox(height: 15,),
                        Text('Email Address',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                        SizedBox(height: 5,),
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
                        ),
                        SizedBox(height: 15,),
                        Text('Phone Number',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                        SizedBox(height: 5,),
                        TextFormField(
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
                        SizedBox(height: 15,),
                        Text('Password',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                        SizedBox(height: 5,),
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

                        SizedBox(height: 15,),
                        Text('Confirm Password',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                        SizedBox(height: 5,),
                        TextFormField(
                          style: TextStyle(
                              fontSize: 20
                          ),
                          obscureText: hidePassword,
                          controller: _confirmPassword,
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
                                  Text('Confirm Password (**********)',style: TextStyle(fontSize: 20),)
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
                            if(value != _passwordController.text)
                              {
                                return "Passwords do not match";
                              }
                            return null;
                          },
                        ),
                        SizedBox(height: 20,),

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
                            child: Text('CREATE ACCOUNT',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                          ),
                        ),

                        SizedBox(height: 20,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Already have an account?',style: TextStyle(fontSize: 20),),
                            TextButton(
                                onPressed: (){
                                  Navigator.pop(context);
                                },
                                child: Text('Login',style: TextStyle(fontSize: 20,color: color),)
                            )
                          ],
                        ),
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
