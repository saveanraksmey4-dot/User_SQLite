import 'dart:convert';

class User{
  final int id;
  final String name;
  final String email;
  final String dob;
  final String gender;
  final String status;
  final String phone;
  final String address;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.dob,
    required this.gender,
    required this.status,
    required this.phone,
    required this.address
  });

  factory User.fromJson(Map<String, dynamic> json){
    return User(
        id: json["id"] as int,
        name: json["name"] as String,
        email: json["email"] as String,
      dob: json["dob"] as String,
      gender: json["gender"] as String,
      status: json["status"] as String,
      phone: json["phone"] as String,
      address: json["address"] as String
    );
  }

  Map<String, dynamic> toJson(){
    return {
      "id" : this.id,
      "name" : this.name,
      "email" : this.email,
      "dob" : this.dob,
      "gender" : this.gender,
      "status" : this.status,
      "phone" : this.phone,
      "address" : this.address
    };
  }
}