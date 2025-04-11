// import 'package:appwrite/models.dart';
// import 'package:flutter/material.dart';
// import 'package:khud/appwrite/auth_api.dart';
// import 'package:khud/components/alert_component.dart';
// import 'package:khud/constants/constants.dart';
//
// class AlertScreen extends StatefulWidget {
//   const AlertScreen({super.key});
//
//   @override
//   State<AlertScreen> createState() => _AlertScreenState();
// }
//
// class _AlertScreenState extends State<AlertScreen> {
//   final bool isAlerts = true;
//   late Future<List<Document>> alerts;
//
//   @override
//   void initState() {
//     alerts = getAlerts();
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         appBar: AppBar(
//           scrolledUnderElevation: 0,
//           elevation: 0,
//           backgroundColor: Color(0xFFF7E739),
//           automaticallyImplyLeading: false,
//           centerTitle: true,
//           title: Text(
//             "Alerts",
//             style: TextStyle(
//                 fontWeight: FontWeight.bold, fontSize: 30, color: purpleColor),
//           ),
//         ),
//         resizeToAvoidBottomInset: false,
//         backgroundColor: Color(0xFFF7E739),
//         body: isAlerts
//             ? SingleChildScrollView(
//                 physics: BouncingScrollPhysics(),
//                 child: Column(
//                   children: [
//                     StreamBuilder<List<Document>>(
//                         stream: await getAlerts(),
//                         builder: (context, snapshot) {
//                           if (snapshot.connectionState ==
//                               ConnectionState.waiting) {
//                             return Center(
//                                 child:
//                                     CircularProgressIndicator()); // Loading state
//                           } else if (snapshot.hasError) {
//                             return Center(child: Text("Error fetching alerts"));
//                           } else if (!snapshot.hasData ||
//                               snapshot.data!.isEmpty) {
//                             return Center(child: Text("No alerts found"));
//                           } else {
//                             return SizedBox(
//                                 // Wrap with SizedBox
//                                 height: MediaQuery.of(context).size.height *
//                                     0.8, // Give it a height
//                                 child: ListView.builder(
//                                     itemCount: snapshot.data!.length,
//                                     itemBuilder: (context, index) {
//                                       Document alert = snapshot.data![index];
//                                       return AlertComponent(
//                                         id:alert.$id,
//                                         title: alert.data["title"],
//                                         description: alert.data["description"],
//                                         alertDate: DateTime.parse(
//                                                 alert.data["alertDate"])
//                                             .toLocal(),
//                                         createdAt: DateTime.parse(alert.$createdAt).toLocal()
//                                       );
//                                     }));
//                           }
//                         })
//                   ],
//                 ))
//             : Center(
//                 child: Padding(
//                   padding: const EdgeInsets.all(20.0),
//                   child: Container(
//                     height: 50,
//                     decoration: BoxDecoration(
//                         color: Color(0xFF2B2D42),
//                         borderRadius: BorderRadius.circular(25)),
//                     width: double.infinity, // Make it as wide as the screen
//                     padding: EdgeInsets.symmetric(horizontal: 25),
//                     child: Center(
//                       child: Text(
//                         "You will see your upcoming alerts here",
//                         style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             color: Color(0xFFF7F7F9)),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//       ),
//     );
//   }
// }

import 'dart:async';
import 'package:appwrite/appwrite.dart';
import 'package:appwrite/models.dart';
import 'package:flutter/material.dart';
import 'package:khud/appwrite/auth_api.dart';
import 'package:khud/components/alert_component.dart';
import 'package:khud/constants/constants.dart';

class AlertScreen extends StatefulWidget {
  const AlertScreen({super.key});

  @override
  State<AlertScreen> createState() => _AlertScreenState();
}

class _AlertScreenState extends State<AlertScreen> {
  final Realtime realtime = Realtime(client);
  late RealtimeSubscription subscription;
  final StreamController<List<Document>> _alertsStreamController = StreamController.broadcast();

  @override
  void initState() {
    super.initState();
    fetchInitialAlerts(); // ✅ Fetch alerts initially
    _setupRealtimeListener(); // ✅ Listen for changes
  }

  // ✅ Fetch initial alerts from Appwrite
  void fetchInitialAlerts() async {
    List<Document> latestAlerts = await getMistakes(false);
    _alertsStreamController.add(latestAlerts);
  }

  // ✅ Setup real-time listener
  void _setupRealtimeListener() async {
    final User user = await account.get();
    subscription = realtime.subscribe(
        ['databases.$appwriteDatabaseId.collections.$appwriteMistakesCollectionId.documents']);

    subscription.stream.listen((response) async {
      print("📢 Real-time event received: ${response.payload}");
      if (response.payload.isNotEmpty == true) {
        final String updatedBy = response.payload['userId']; // Get the user ID who triggered the event

        if (updatedBy == user.$id) { // 🔥 Only fetch if the logged-in user made the change
          print("✅ Fetching new alerts, triggered by current user.");
          fetchInitialAlerts();
        } else {
          print("🚫 Ignoring update from another user.");
        }
      }
    });
  }

  @override
  void dispose() {
    subscription.close(); // ✅ Close the real-time subscription
    _alertsStreamController.close(); // ✅ Close the stream
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
          elevation: 0,
          backgroundColor: Color(0xFFF7E739),
          automaticallyImplyLeading: false,
          centerTitle: true,
          title: Text(
            "Alerts",
            style: TextStyle(
                fontWeight: FontWeight.bold, fontSize: 30, color: purpleColor),
          ),
        ),
        resizeToAvoidBottomInset: false,
        backgroundColor: Color(0xFFF7E739),
        body: StreamBuilder<List<Document>>(
            stream: _alertsStreamController.stream, // ✅ Listen to real-time updates
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator()); // Loading state
              } else if (snapshot.hasError) {
                return Center(child: Text("Error fetching alerts"));
              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return Center(child: Text("No alerts found", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),));
              } else {
                return ListView.builder(
                    itemCount: snapshot.data!.length,
                    itemBuilder: (context, index) {
                      Document alert = snapshot.data![index];
                      return AlertComponent(
                        id: alert.$id,
                        title: alert.data["title"],
                        description: alert.data["description"],
                        alertDate: DateTime.parse(alert.data["alertDate"]).toLocal(),
                        createdAt: DateTime.parse(alert.$createdAt).toLocal(),
                        show:true,
                        uniqueId: int.parse(alert.data["uniqueId"]),
                      );
                    }
                );
              }
            }
        ),
      ),
    );
  }
}
