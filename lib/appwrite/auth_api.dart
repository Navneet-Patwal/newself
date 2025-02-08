import 'package:appwrite/appwrite.dart';
import 'package:appwrite/enums.dart';

Client client = Client()
    .setEndpoint("https://cloud.appwrite.io/v1")
    .setProject("6790f59100263570c236");
var avatar =  Avatars(client);

var account = Account(client);

//const databases =   Databases(client);


Future<bool> googleSignIn() async{
  try{
    await account.createOAuth2Session(
      provider:OAuthProvider.google,
    );

    return true;
  } catch (e){
    return false;
  }
}

getCurrentUser() async {
  try{
    final response = await account.get();
    //var userAvatar = avatar.getInitials();
    return response.name;
  }catch(e){
    return "user";
  }
}