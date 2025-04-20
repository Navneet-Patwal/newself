import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:khud/appwrite/auth_api.dart';
import 'package:khud/constants/constants.dart';
import 'package:khud/screens/authscreens/get_started_screen.dart';
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}



class _ProfileScreenState extends State<ProfileScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: yellowColor,
      appBar: AppBar(
        title: const Text("Account Settings", style: TextStyle(color: purpleColor, fontWeight: FontWeight.w900),),
        backgroundColor: yellowColor,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            ListTile(
              leading: const Icon(Icons.person, color: purpleColor),
              title: const Text(
                "Account Information",
                style: TextStyle(color:purpleColor,fontSize: 16, fontWeight: FontWeight.bold),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Navigate to profile details
              },
            ),

            const Divider(color: purpleColor,),

            ListTile(
              leading: const Icon(Icons.logout, color: Colors.redAccent),
              title: const Text(
                "Logout",
                style: TextStyle(fontSize: 16, color: purpleColor, fontWeight: FontWeight.bold),
              ),
              onTap: () {
               logOut();
               Navigator.pushReplacement(context, MaterialPageRoute(builder: (c)=> GetStartedScreen()));
              },
            ),

            const Divider(color: purpleColor,),

            ListTile(
              leading: const Icon(Icons.delete, color: Colors.red),
              title: const Text(
                "Delete My Info",
                style: TextStyle(fontSize: 16, color: purpleColor, fontWeight: FontWeight.bold),
              ),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text('Are you sure?'),
                    content: Text('This information will delete permanently'),
                    actions: [
                      TextButton(
                        child: Text('Cancel'),
                        onPressed: () => Navigator.pop(context),
                      ),
                      ElevatedButton(
                        child: Text('Delete'),
                        onPressed: () {
                         deleteAllData(context);
                        },
                      ),
                    ],
                  ),
                );
              },
            ),

            const Divider( color: purpleColor,),

            ListTile(
              leading: const Icon(Icons.feedback_outlined, color: purpleColor),
              title: const Text(
                "Send Feedback",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: purpleColor),
              ),
              onTap: () {
               launchMailApp();
              },
            ),

            const SizedBox(height: 30),
            const Text(
              "App Version 1.0.0",
              style: TextStyle(color: purpleColor),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
