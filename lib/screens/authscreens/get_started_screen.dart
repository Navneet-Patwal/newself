import 'package:flutter/material.dart';
import 'package:khud/appwrite/auth_api.dart';
import 'package:khud/bottomNavBar/bottom_nav_bar.dart';
import 'package:khud/constants/constants.dart';
import 'package:khud/database/supabase.dart';
import 'package:khud/screens/authscreens/login_screen.dart';


class GetStartedScreen extends StatefulWidget {
  const GetStartedScreen({super.key});

  @override
  State<GetStartedScreen> createState() => _GetStartedScreenState();
}

class _GetStartedScreenState extends State<GetStartedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7E739),
        body: Stack(
          children: [
            Center(
              child: Image.asset("assets/getting_started_yellow.png",
                fit: BoxFit.contain,
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Wrap(
                    children:[ Text(
                      "Are you ready?${'\n'}Get relax & forgot${'\n'}"
                          "your mistakes${'\n'}"
                          "${'\n'}"
                          "I'm here to remember them for you"
                      , style: TextStyle(color: Color(0xFF2B2D42), fontSize: 24, fontWeight: FontWeight.bold),
                    ),]
                ),
                const SizedBox(height: 400,),
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 20.0,
                          height: 20.0,
                          margin: EdgeInsets.symmetric(horizontal: 8.0),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFF2B2D42),
                          ),
                        ),
                        Container(
                          width: 20.0,
                          height: 20.0,
                          margin: EdgeInsets.symmetric(horizontal: 8.0),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFF2B2D42),
                          ),
                        ),
                        Container(
                          width: 20.0,
                          height: 20.0,
                          margin: EdgeInsets.symmetric(horizontal: 8.0),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFF2B2D42),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 50,),
                ElevatedButton(onPressed: () async {
                    await getLogin();
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (c)=>BottomNavBar()));
                },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25)
                    ),
                    backgroundColor: Color(0xFF2B2D42),
                    minimumSize: Size(MediaQuery.of(context).size.width*0.8, 50)
                  ),
                  child:Text("Get Started", style: TextStyle(color: Color(0xFFF7F7F9), fontWeight: FontWeight.bold, fontSize: 22,letterSpacing: 2),),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                  Text("Already have an account?", style: TextStyle(color: Color(0xFF2B2D42),
                      fontWeight: FontWeight.bold,
                      fontSize: 16),),
                 TextButton(onPressed: (){
                   Navigator.pushReplacement(context, MaterialPageRoute(builder: (c)=> LoginScreen()));
                 },
                     child: Text("Login",style: TextStyle(color: Color(0xFF2B2D42),
                         fontWeight: FontWeight.bold,fontSize: 16)),)
                ],)
              ],
            ),
          ],
        ),
    );
  }
}
