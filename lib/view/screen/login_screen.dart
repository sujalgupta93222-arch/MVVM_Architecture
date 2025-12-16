import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:mvvm/res/component/round_button.dart';
import 'package:mvvm/utility/routes/routes_name.dart';
import 'package:mvvm/utility/utils.dart';
import 'package:mvvm/viewmodel/auth_view_model.dart';
import 'package:mvvm/viewmodel/password_view_provider.dart';
import 'package:provider/provider.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroler = TextEditingController();

  FocusNode emailfocusnode = FocusNode();
  FocusNode passwordfocusnode = FocusNode();

  @override
  void dispose(){
    super.dispose();
  emailcontroller.dispose();
  passwordcontroler.dispose();

  emailfocusnode.dispose();
  passwordfocusnode.dispose();
  }


  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 1; 
    final authViewModel = Provider.of<AuthViewModel>(context);
  
    return Scaffold(
         appBar: AppBar(
        title: Text('Login',style: TextStyle(fontWeight: FontWeight.bold),),
        centerTitle: true,
        backgroundColor: Colors.red,
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Card(
                 margin: EdgeInsets.only(left: 15, right: 15),
                 elevation: 10,
                 shadowColor: Colors.black54,
                 shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                 ),
                 
                
                child: Container(
                  padding: EdgeInsets.all(16),
                  height: 300,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        spreadRadius: 5,
                        blurRadius: 10,
                        offset: Offset(0,9),
                      )
                    ]
                  ),

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Center(
                        child: 
                         TextFormField(
                          controller: emailcontroller,
                          focusNode: emailfocusnode,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            labelText: 'Email',
                            hintText: 'Enter Your Email',
                            prefixIcon: Icon(Icons.email_outlined),
                            
                                  
                                  
                          ),
                           onFieldSubmitted: (value) {
                    Utils.feildfocusnode(context, emailfocusnode, passwordfocusnode);

                  },
                        ),
                      ),
                   
                                SizedBox(height: 15,),
                                Consumer<PasswordViewProvider>(builder: ( context, provider, child){
                        return TextFormField(
                       controller: passwordcontroler,
                       obscureText: provider.hidden,
                       obscuringCharacter: '*',
                       focusNode: passwordfocusnode,
                       
                       
                       
                  decoration: InputDecoration(
                    labelText: 'Password',
                    hintText: 'Enter Your Password',
                    prefixIcon: Icon(Icons.lock_clock_outlined),
                    suffixIcon: IconButton(onPressed: (){
                      provider.passwordview();

                    }, icon: provider.hidden ?  Icon(Icons.visibility_off_outlined) : Icon(Icons.visibility),
                    
                    
                            
                  ),
                        ),
                        );
                                },
                 
                  
                                ),
  
                                 ],
                               
                  ),
                ),
              ),
                SizedBox(height: height * .085,),
                RoundButton(title: 'Login1',
                loading: authViewModel.loading,
                  onPress: (){
                    if(emailcontroller.text.isEmpty){
                      Utils.flushbarerrormessage('Please  Enter Email', context);
                    }else if(passwordcontroler.text.isEmpty){
                      Utils.flushbarerrormessage('Please  Enter Password', context);
                    }else if(passwordcontroler.text.length < 6){
                      Utils.flushbarerrormessage('Please  Enter Password At least 6 charater ', context);
                    }else{
                      // Map data = {
                      //   'email' : emailcontroller.text.toString(),
                      //   'password' : passwordcontroler.text.toString(),
                      // };
                      // authViewModel.loginApi(data,context);
                      Navigator.pushNamed(context, RoutesName.home);
                      print('API hit');
                    }

                },),
                SizedBox(height: 9,),
                InkWell(
  onTap: () {
    // yaha apna kaam likho
    Navigator.pushNamed(context, RoutesName.signup);
  },
  child: Text(
    "Don't have an account? Sign Up",
    style: TextStyle(
      color: Colors.blue,
      fontWeight: FontWeight.bold,
    ),
  ),
)


             
              
            ],
          ),
        ),
    ),
    );
  }
}