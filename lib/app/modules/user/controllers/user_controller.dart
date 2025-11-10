import 'package:discussion_pro/app/modules/user/database/database_helper.dart';
import 'package:discussion_pro/app/modules/user/model/User.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
// import 'package:user_sqlite/app/modules/user/database/database_helper.dart';
// import 'package:user_sqlite/app/modules/user/model/User.dart';

class UserController extends GetxController{
  RxString gender = RxString("Male");
  RxString genderEdit = RxString("");
  RxBool status = RxBool(false);
  RxBool statusEdit = RxBool(false);
  RxList<User> users = RxList<User>([]);
  Rxn<Map<String, dynamic>> user = Rxn<Map<String, dynamic>>();
  RxList<User> allUsers = RxList<User>();
  final message = "".obs;
  // Rxn<List<User>> result = Rxn<List<User>>();
  Future<void> createUser(Map<String, dynamic> row)async{
    try{
      final id = await DatabaseHelper.insertUser(row: row);
      if(id > 0){
        await getAllUsers();
      }
    }catch(e){
      Get.snackbar("Error Exception", e.toString());
    }
  }

  Future<void> getAllUsers()async{
    try{
      final data = await DatabaseHelper.getAllUsers();
      users.value = data.map<User>((element) => User.fromJson(element)).toList();
      allUsers.value = data.map<User>((element) => User.fromJson(element)).toList();
      // print("User length : " + users.length.toString());
    }catch(e){
      print("Error Exception : " + e.toString());
    }
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getAllUsers();
  }

  Future<void> deleteUser({required int id})async{
    try{
      final int reuslt = await DatabaseHelper.deleteUser(id: id);
      if(reuslt != 0){
        await getAllUsers();
      }
    }catch(e){
      Get.snackbar("Error Exception", e.toString());
    }
  }

  Future<void> getUserById({required int id})async{
    try{
      user.value = await DatabaseHelper.getByIdUser(id: id);
      // print("User : " + user.toString());
    }catch(e){
      print("Error Exception : " + e.toString());
    }
  }

  Future<void> updateUser({required int id, required Map<String, dynamic> row})async{
    try{
      final int result = await DatabaseHelper.updateUser(id: id, row: row);
      if(result > 0){
        await getAllUsers();
      }
    }catch(e){
      print("Error Exception : " + e.toString());
    }
  }

  void searchUser({required String text}){
    users.clear();// clear users variable in list for don't keep old value.
    message.value = ""; // Clear message at the start of a new search
    if(text.isEmpty){
      //If search box is empty that users variable will display allUsers variable.
      users.assignAll(allUsers);
    }else{
      // Filter user base on text variable that representation word in search box.
      final result = allUsers.where((element){
        final username = element.name.toLowerCase();
        return username.contains(text.toLowerCase());
      }).toList();
      if(result.isEmpty){
        message.value = "Data not found";
      }else{
        users.assignAll(result);
      }
    }
  }
}