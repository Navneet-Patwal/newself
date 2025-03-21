import 'package:appwrite/appwrite.dart';
import 'package:appwrite/enums.dart';
import 'package:appwrite/models.dart';
import 'package:khud/constants/constants.dart';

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
    print("erors is $e");
    return false;
  }

}

Future<Object> getCurrentUser() async{
  final User user = await account.get();
  if(user.$id.isNotEmpty){
    print("user:------${user.name}");
   final  bytes = await avatar.getInitials(
      name: user.name,// optional
     width: 100,
     height: 100,
     background: '2B2D42',
    );
   print(bytes);
   return bytes;
  }
  return "Error";

}


//const databases =   Databases(client);

Future<bool> checkActivatedSession() async{
  try{
    await account.getSession(sessionId: "current");
    print("Activated session found:");
    isLoggedIN=true;
    return true;
  } catch (e){
    print("Activated session not found");
    return false;
  }
}

Future<bool> logOut() async {
  try{
    await account.deleteSession(sessionId: "current");
    isLoggedIN=false;
    return true;
  } catch (e){
    print("failed to delete session");
    return false;
  }
}


saveMistake(title, description,alertDate) async{
  try{
    print("userId: \ntitle:$title\n descp: $description\n alertDate:$alertDate");
    await databases.createDocument(
      databaseId: appwriteDatabaseId,
      collectionId: '67bbf85c003c70b74eb5',
      documentId: ID.unique(),
      data: {
        'userId': "0hsdsif78wswhzxuxciu",
        'title': title,
        'description': description,
        'alertDate': alertDate.toUtc().toIso8601String(),
        'mistakeId': ID.unique()
        // Optional
      },
    );
  } catch (e){
    print("some error occurred $e");
    return;
  }

}


Future<List<Document>> getAlerts() async{
  try {
    DocumentList result = await databases.listDocuments(
      databaseId: appwriteDatabaseId,
      collectionId: "67bbf85c003c70b74eb5",
    );

    print(result.documents);
    return result.documents;

  } catch (e) {
    print("Error fetching mistakes: $e");
    return [];
  }
}

