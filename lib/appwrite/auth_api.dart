import 'package:appwrite/appwrite.dart';
import 'package:appwrite/enums.dart';
import 'package:appwrite/models.dart';
import 'package:flutter/cupertino.dart';
import 'package:khud/constants/constants.dart';

final Client client = Client()
    .setEndpoint("https://cloud.appwrite.io/v1")
    .setProject("6790f59100263570c236");



final account = Account(client);
final avatar = Avatars(client);


Future<bool> getLogin() async {
  try{
    await account.createOAuth2Session(provider: OAuthProvider.google);
    final session = await account.getSession(sessionId: "current");
    isLoggedIN=true;
    return true;

  } catch (e){
    print("erors is ${e}");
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
    final session = await account.getSession(sessionId: "current");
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

