import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
const String appwriteProjectId = "6790f59100263570c236";
const String appwriteDatabaseId = "67bbf0c00010f82a30a8";
const String appwriteAlertCollectionId = "67bbfa14003cc19791c9";
const String appwriteMistakesCollectionId = "67bbf85c003c70b74eb5";

const String appwriteUrl = "https://cloud.appwrite.io/v1";
const Color yellowColor = Color(0xFFFFDE39);
const Color purpleColor = Color(0xFF2B2D42);
const Color whiteColor = Color(0xFFF7F7F9);
const Color learning = Color(0xFF4DB6AC);
const Color turquoise = Color(0xFF41E2BA);
const Color pinky = Color(0xFFE86A92);
bool isLoggedIN = false;
String userName = "";
final Map<String, List<String>> categories = {
  "Cognitive Mistakes": ["Misunderstanding", "Assumption Error", "Lack of Attention to Details", "Overconfidence"],
  "Procedural Mistakes": ["Skipping Mistakes", "Miscommunication", "Technical Mistakes", "Time Mismanagement"],
  "Emotional Mistakes": ["Impulsivity", "Fear of Failure", "Overreaction", "Ignoring Feedback"],
  "Social & Interpersonal":["Lack of Empathy", "Speaking Without Thinking","Trusting the Wrong Person", "Poor Conflict Resolution"],
  "Ethical & Moral": ["Dishonesty", "Breaking Commitments", "Unethical Decision Making"],
  "Learning & Growth" :["Not Asking for Help", "Resisting Change", "Not Reviewing Past Mistakes"],
  "Others": ["Others"]
};

List<Color> colorsPieChart = [
  Colors.redAccent, // Stands out well
  Colors.deepPurple, // Strong contrast
  Colors.teal, // Good balance with yellow
  Colors.blueAccent, // Stands out and is readable
  Colors.deepOrange, // Strong contrast
  Colors.green, // A nice natural contrast
  Colors.brown,
];

final Map<String, List<String>> mistakeCategories = {
  "Cognitive Mistakes": [
    "Misunderstanding",
    "Assumption Error",
    "Lack of Attention to Detail",
    "Overconfidence"
  ],
  "Procedural Mistakes": [
    "Skipping Steps",
    "Miscommunication",
    "Technical Mistake",
    "Time Mismanagement"
  ],
  "Emotional Mistakes": [
    "Impulsivity",
    "Fear of Failure",
    "Overreaction",
    "Ignoring Feedback"
  ],
  "Social & Interpersonal Mistakes": [
    "Lack of Empathy",
    "Speaking Without Thinking",
    "Trusting the Wrong Person",
    "Poor Conflict Resolution"
  ],
  "Ethical & Moral Mistakes": [
    "Dishonesty",
    "Breaking Commitments",
    "Unethical Decision-Making"
  ],
  "Learning & Growth Mistakes": [
    "Not Asking for Help",
    "Resisting Change",
    "Not Reviewing Past Mistakes"
  ],
};

final Map<String, Color> iconsColors = {
  "Cognitive Mistakes": Color(0xFF3F51B5),
  "Procedural Mistakes": Color(0xFF003366),
  "Emotional Mistakes": Color(0xFFFF4F58),
  "Social & Interpersonal Mistakes": Color(0xFF672A4E),
  "Ethical & Moral Mistakes": Color(0xFF0B6E4F),
  "Learning & Growth Mistakes": Color(0xFF235789),
};

final Map<String, IconData> categoryIcons = {
  "Cognitive Mistakes": Icons.lightbulb,
  "Procedural Mistakes": Icons.settings,
  "Emotional Mistakes": Icons.favorite,
  "Social & Interpersonal Mistakes": Icons.group,
  "Ethical & Moral Mistakes": Icons.balance,
  "Learning & Growth Mistakes": Icons.school,
};

launchMapFromDestinationToDestination(sourceLat, sourceLong, destinationLat, destinationLong) async {

  String mapOptions =
  [
    'saddr=$sourceLat,$sourceLong',
    'daddr=$destinationLat,$destinationLong'
        'dir_action=navigate'
  ].join('&');

  final googleMapUrl = 'https://www.google.com/maps?$mapOptions';
  if(await launchUrl(Uri.parse(googleMapUrl))){
    await launchUrl(Uri.parse(googleMapUrl));
  }else{
    throw "Something went wrong try again!";
  }

}

void launchMailApp() async {
  String title = 'Feedback about the Mistakes App';
  final Uri emailLaunchUri = Uri(
    scheme: 'mailto',
    path: 'navneetpatwal8@gmail.com',
    queryParameters: {
      'subject': title,
    },
  );

  if (await launchUrl(emailLaunchUri)) {
    await launchUrl(emailLaunchUri, mode: LaunchMode.externalApplication);
  } else {
    debugPrint("🚫 Could not launch email client.");
  }
}
