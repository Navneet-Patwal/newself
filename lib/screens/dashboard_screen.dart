import 'dart:typed_data';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:appwrite/appwrite.dart';
import 'package:khud/appwrite/auth_api.dart';
import 'package:khud/constants/constants.dart';
import 'package:khud/screens/profile_screen.dart';
import '../charts/mistakes_bar_chart.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final Realtime realtime = Realtime(client);
  late RealtimeSubscription subscription;
  final StreamController<Map<String, Map<String, int>>> _mistakeStatsStreamController =
  StreamController.broadcast();

  @override
  void initState() {
    super.initState();
    fetchInitialMistakeStats(); // ✅ Fetch initial stats
    _setupRealtimeListener(); // ✅ Setup real-time listener
  }

  // ✅ Fetch initial mistake stats
  void fetchInitialMistakeStats() async {
    Map<String, Map<String, int>> latestStats = await getMistakeStats();
    _mistakeStatsStreamController.add(latestStats);
  }

  // ✅ Setup real-time listener for mistake stats
  void _setupRealtimeListener() {
    final Realtime realtime = Realtime(client); // Assuming 'client' is accessible here
    subscription = realtime.subscribe([
      'databases.$appwriteDatabaseId.collections.$appwriteMistakesCollectionId.documents'
    ]);

    subscription.stream.listen((response) async {
      if (response.payload.isNotEmpty) {
        //print("➕➕➕ dash board $response");
        if (response.events.any((event) =>
        event.contains('.create') || event.contains('.update') || event.contains('.delete'))) {
          fetchInitialMistakeStats(); // Fetch updated stats
        }
      }
    });
  }

  @override
  void dispose() {
    subscription.close(); // ✅ Close the real-time subscription
    _mistakeStatsStreamController.close(); // ✅ Close the stream
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Color(0xFFF7E739),
        body: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 10),
              InkWell(
                onTap: (){

                  Navigator.push(context, MaterialPageRoute(builder: (c)=> ProfileScreen()));
                },
                child: FutureBuilder(
                  future: getCurrentUser(),
                  builder: (context, snapshot) {
                    return snapshot.hasData && snapshot.data != null
                        ? ClipOval(
                      child: Image.memory(
                        snapshot.data! as Uint8List,
                        width: 80,
                        height: 80,
                      ),
                    )
                        : CircularProgressIndicator();
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                      color: Color(0xFF2B2D42),
                      borderRadius: BorderRadius.circular(25)),
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 25),
                  child: Center(
                    child: Text(
                      "Here you can track things",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFF7F7F9)),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 15),
                child: StreamBuilder<Map<String, Map<String, int>>>(
                  stream: _mistakeStatsStreamController.stream,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const CircularProgressIndicator();
                    }

                    if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return const Text("No mistake data available");
                    }

                    // Extract data
                    Map<String, Map<String, int>> mistakeData = snapshot.data!;
                    Map<String, int> categoryCounts = {
                      for (var entry in mistakeData.entries)
                        entry.key: entry.value.values.fold(0, (a, b) => a + b)
                    };

                    return MistakesBarChart(
                      mistakeStats: categoryCounts,
                      subCategoryMistakeStats: mistakeData,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
