import 'package:appwrite/appwrite.dart';
import 'package:appwrite/enums.dart';
import 'package:appwrite/models.dart';
import 'package:flutter/material.dart';
import 'package:khud/bottomNavBar/bottom_nav_bar.dart';
import 'package:khud/constants/constants.dart';
import 'package:khud/notifications/notification.dart';
import '../models/snackbar_model.dart';

final Client client = Client()
    .setEndpoint("https://cloud.appwrite.io/v1")
    .setProject("6790f59100263570c236");

final account = Account(client);
final avatar = Avatars(client);
final databases =  Databases(client);




Future<bool> getLogin() async {
  try{
    await account.createOAuth2Session(provider: OAuthProvider.google);
    await account.getSession(sessionId: "current");
    isLoggedIN=true;
    return true;

  } catch (e){
    // print("errors is $e");
    return false;
  }

}

Future<Object> getCurrentUser() async{
  final User user = await account.get();
  userName = user.name;
  if(user.$id.isNotEmpty){
   final  bytes = await avatar.getInitials(
      name: user.name,// optional
     width: 100,
     height: 100,
     background: '2B2D42',
    );
   return bytes;
  }
  return "Error";

}


//const databases =   Databases(client);

Future<bool> checkActivatedSession() async{
  try{
    await account.getSession(sessionId: "current");
    //print("Activated session found:");
    final User user = await account.get();
    userName = user.name;
    isLoggedIN=true;
    return true;
  } catch (e){
    //print("Activated session not found");
    return false;
  }
}

Future<bool> logOut() async {
  try{
    await account.deleteSession(sessionId: "current");
    isLoggedIN=false;
    return true;
  } catch (e){
    //print("failed to delete session");
    return false;
  }
}


 Future<int> saveMistake(title, description,alertDate, selectedCategory, selectedSubCategory) async{
  try{
    final User user = await account.get();
    int uniqueId = DateTime.now().millisecondsSinceEpoch.remainder(100000);
   if(user.$id.isNotEmpty){
     await databases.createDocument(
       databaseId: appwriteDatabaseId,
       collectionId: appwriteMistakesCollectionId,
       documentId: ID.unique(),
       data: {
         'userId': user.$id,
         'title': title,
         'description': description,
         'alertDate': alertDate.toUtc().toIso8601String(),
         'categoryId': selectedCategory,
         'subCategoryId': selectedSubCategory,
         'alertOn':true,
         'uniqueId':uniqueId.toString()
       },
     );
   }
   return uniqueId;
  } catch (e){
    print("some error occurred $e");
    return -1;
  }

}


Future<List<Document>> getMistakes(bool getting) async{
  try {
    final User user = await account.get();
    DocumentList result = await databases.listDocuments(
      databaseId: appwriteDatabaseId,
      collectionId: "67bbf85c003c70b74eb5",
      queries: getting?[
        Query.equal("userId", user.$id),
      ]:[Query.equal("userId", user.$id),Query.equal("alertOn",true)]
    );


    // print(result.documents);
    return result.documents;

  } catch (e) {
    // print("Error fetching mistakes: $e");
    return [];
  }
}


Future<bool> deleteDocument(String documentId) async {
  try {
    await databases.deleteDocument(
      databaseId: appwriteDatabaseId, // Replace with your Appwrite Database ID
      collectionId: appwriteMistakesCollectionId, // Replace with your Appwrite Collection ID
      documentId: documentId,
    );
    // print("Document deleted successfully!");
    return true;
  } catch (e) {
    // print("Error deleting document: $e");
    return false;
  }
}

Future<void> confirmDelete(BuildContext context, String documentId) async {
  bool? confirm = await showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text("Delete Document"),
        content: Text("Are you sure you want to delete this document?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context, true);
              MyBar.showSnackBar("Alert is deleted", context);
            },
            child: Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      );
    },
  );

  if (confirm == true) {
    await deleteDocument(documentId);
  }
}


Future<Map<String, Map<String, int>>> getMistakeStats() async {
  final database = Databases(client);
  final User user = await account.get();

  try {
    final response = await database.listDocuments(
      databaseId: appwriteDatabaseId,
      collectionId: appwriteMistakesCollectionId,
      queries: [
        Query.equal("userId", user.$id),
      ],
    );

    Map<String, Map<String, int>> mistakeData = {}; // Category -> Subcategory -> Count

    for (var doc in response.documents) {
      String category = doc.data["categoryId"];
      String subCategory = doc.data["subCategoryId"]; // Ensure each mistake has a subcategory

      if (!mistakeData.containsKey(category)) {
        mistakeData[category] = {};
      }

      mistakeData[category]![subCategory] = (mistakeData[category]![subCategory] ?? 0) + 1;
    }

    return mistakeData;
  } catch (e) {
    //print("Error fetching mistake stats: $e");
    return {};
  }
}

Future<List<Document>> getMistakesList(String category, String subCategory) async {
  final database = Databases(client);
  final User user = await account.get();

  try {
    print("👻 this is the catgoer $category and $subCategory");
    final response = await database.listDocuments(
      databaseId: appwriteDatabaseId,
      collectionId: appwriteMistakesCollectionId,
      queries: [
        Query.equal("userId", user.$id),
        Query.equal("categoryId", category),
        Query.equal("subCategoryId", subCategory),
      ],
    );

    // Ensure the function returns a List<String>
    print("🙏🏻🙏🏻🙏🏻🙏🏻 $response");
    return response.documents;
  } catch (e) {
    print("Error fetching mistakes: $e");
    return []; // Return an empty list if there's an error
  }
}


Future<List<Document>> subCategoryMistakes(String subcategory) async{
  try {
    final User user = await account.get();
    DocumentList result = await databases.listDocuments(
      databaseId: appwriteDatabaseId,
      collectionId: "67bbf85c003c70b74eb5",
      queries: [
        Query.equal("userId", user.$id), // ✅ Fetch only mistakes of this user
        Query.equal('subCategoryId', subcategory), // Fetch only of this sub category
      ],
    );
    // print(result.documents);
    return result.documents;

  } catch (e) {
    // print("Error fetching mistakes: $e");
    return [];
  }
}

Future<bool> deleteAlert(String mistakeId) async {
  try {
    await databases.updateDocument(
      databaseId: appwriteDatabaseId, // Replace with your Appwrite Database ID
      collectionId: appwriteMistakesCollectionId, // Replace with your Appwrite Collection ID
      documentId: mistakeId,
      data: {
        "alertOn":false
      }
    );
    // print("Document deleted successfully!");
    return true;
  } catch (e) {
    // print("Error deleting document: $e");
    return false;
  }
}


//update mistake title description
Future<bool> updateMistake(String id,String title, String description) async{
  try{
    await databases.updateDocument(
      databaseId: appwriteDatabaseId,
      collectionId: appwriteMistakesCollectionId,
      documentId: id,
      data: {
        'title': title,
        'description': description,
      },
    );
    return true;
  } catch (e){
    print("error occured $e");
    return false;
  }
}


Future<void> deleteAllData(BuildContext context) async {
  try {

    final User user = await account.get();

    // Get all documents where userId matches current user's ID
   DocumentList documents = await databases.listDocuments(
     databaseId: appwriteDatabaseId,
      collectionId: appwriteMistakesCollectionId,  // Replace with your collection ID
      queries: [Query.equal('userId', user.$id)],
    );

    for (var document in documents.documents) {
      // Delete each document
      await databases.deleteDocument(
        databaseId: appwriteDatabaseId,
        collectionId: appwriteMistakesCollectionId,
        documentId: document.$id,
      );
    }
    NotiService().cancelAllNotifications();
    if(!context.mounted) return;
   Navigator.pushReplacement(context, MaterialPageRoute(builder: (c)=> BottomNavBar()));
  } catch (e) {
    SnackBar(content:Text("Error in deleting data"));
  }
}

