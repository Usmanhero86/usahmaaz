import 'package:get/get.dart';

class UserRepository extends GetxController{
  static UserRepository get instance => Get.find();


  // --- Function to save user data to firestore
  // Future<void> saveUserRecord(UserModel user)async{
  //   try{
  //      await _db.collection('users').doc(user.id).set(user.toJson());
  //   } on FirebaseException catch(e){
  //     throw FirebaseAuthException(code: '');
  //   } on FormatException catch(_){
  //     throw FormatException();
  //   } on PlatformException catch (e){
  //     throw PlatformException(code: '');
  //   } catch (e){
  //     throw "Something went wrong. Please try again";
  //   }
  // }
}