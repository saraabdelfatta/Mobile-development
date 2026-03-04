import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tasky/Screens/home_screen.dart';

class WelcomeScreen extends StatelessWidget {
   WelcomeScreen({super.key});

   //give the acces "the apper hand" of a widget
   // over another widget
   final TextEditingController controller = TextEditingController();
   //relate to the form validation
   final GlobalKey<FormState> _key = GlobalKey<FormState>();

  @override
  //BuildContext context is like the address of the widget
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Color(0xFF181818),
      body: SafeArea(
          child: Center( //move the entire colum to the center
            //to avoid the the overalping
            child: SingleChildScrollView(
              //the big poss that validate all textfiled
              child: Form(
                key: _key,
                child: Column(
                  //the center of the X-axis
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 16,),
                    Row(
                      //the center of the row
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          "assets/images/log.svg",
                          height: 42,
                          width: 42,

                        ),
                        SizedBox(width: 16),
                        Text(
                          "Tasky",
                          style: TextStyle(
                            color: Color(0xffFFFFFF),
                            fontSize: 28,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 108,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Welcome To Tasky ",
                          style: TextStyle(
                            color: Color(0xFFFFFCFC),
                            fontSize: 24,
                            fontWeight: FontWeight.w400,

                          ),
                        ),
                        SvgPicture.asset("assets/images/waving-hand-.svg"),
                      ],
                    ),
                    SizedBox(height: 10,),
                    Text(
                      "Your productivity journey starts here.",
                      style: TextStyle(
                        color: Color(0xFFFFFCFC),
                        fontSize: 16,
                        fontWeight: FontWeight.w400,

                      ),
                    ),
                    SizedBox(height: 24,),
                    SvgPicture.asset(
                        "assets/images/welcome.svg",
                      width: 215,
                      height: 204.39450073242188,
                    ),
                    SizedBox(height: 28,),
                    Padding(
                      padding:  EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Full Name",
                            style: TextStyle(
                              color: Color(0xFFFFFCFC),
                              fontSize: 16,
                              fontWeight: FontWeight.w400,

                            ),
                          ),
                          SizedBox(height: 8,),
                          TextFormField(
                            //validator related only to textformfiled
                            validator: (String? value){
                              if (value!.trim().isEmpty || value==null ){
                                return "Please Enter your full name ";
                              }
                              return null;
                            },
                            //the down hand
                            //we decleare it as parameter
                            controller: controller,
                            style: TextStyle(
                              color: Colors.white, //the color of written word
                            ),
                            decoration: InputDecoration( //the decoration of field
                              //hint text
                              hintText: "e.g. Sarah Khalid",
                              hintStyle: TextStyle(color: Color(0xff6D6D6D)),
                              //the inside color
                              filled: true,
                              fillColor: Color(0xff282828),
                              //outer color
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide.none
                              ) ,
                            ),
                            cursorColor: Colors.white,
                          ),
                          SizedBox(height: 28,),
                          ElevatedButton(
                            onPressed: () async{
                              //shared prefernce
                              final pref = await SharedPreferences.getInstance();
                              //await becouse it is future
                              //it is like telling it wait
                              await pref.setString("username", controller.value.text);
                              //related to form to conect it with the tectfieldform
                              _key.currentState ?. validate();
                              //the upper hand trim()-->remove all space
                              if(_key.currentState ?. validate() ?? false)
                                { //pushReplace is to replace the curren space
                                  Navigator.pushReplacement( //should be ; at the end
                                    //route mean the page that we will go to
                                    //the current address of this widget
                                    context,
                                    //in the place of route
                                    //page of class
                                    //the page will navigate to the Home Screen
                                    MaterialPageRoute(
                                      builder: (BuildContext context){
                                        return HomeScreen(); //should be ; at the end
                                      },
                                    ),
                                  );
                                }
                              else
                                {

                                }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFF15B86C),
                              foregroundColor: Color(0xffFFFCFC),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(100),
                              ),
                              padding: EdgeInsets.zero,
                              //take the width of the screen
                              fixedSize: Size(MediaQuery.of(context).size.width, 40),
                            ),
                            child: Text(
                              "Let’s Get Started",
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
      ),
    );
  }
}
