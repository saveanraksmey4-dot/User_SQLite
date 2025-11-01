import 'package:discussion_pro/app/modules/user/controllers/user_controller.dart';
import 'package:discussion_pro/app/modules/user/model/User.dart';
import 'package:discussion_pro/app/modules/user_details/views/user_details_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
// import 'package:user_sqlite/app/modules/user/controllers/user_controller.dart';
// import 'package:user_sqlite/app/modules/user/model/User.dart';
// import 'package:user_sqlite/app/modules/user_details/views/user_details_view.dart';

class UserView extends StatelessWidget {
  UserView({super.key});
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _userEditController = TextEditingController();
  final TextEditingController _emailEditController = TextEditingController();
  final TextEditingController _dobEditController = TextEditingController();
  final TextEditingController _phoneEditController = TextEditingController();
  final TextEditingController _addressEditController = TextEditingController();
  final UserController _controller = Get.put(UserController());
  DateTime? _dateTime;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset:  true, // ✅ allows body to adjust when keyboard shows
      appBar: AppBar(
        title: Text(
          "User View",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.red,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          children: [
            Container(
              child: TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  hint: Text("Search Username"),
                  label: Text("Username"),
                  prefixIcon: Icon(Icons.search),
                ),
                onChanged: (value) {
                  _controller.searchUser(text: value);
                },
              ),
            ),
            Expanded(
              child: Obx(() {
                if (_controller.message.value.isNotEmpty) {
                  return Center(child: Text("${_controller.message.value}"));
                }
                if (_controller.users.isEmpty) {
                  return Center(child: Text("Data is empty."));
                }

                return ListView.builder(
                  itemCount: _controller.users.length,
                  itemBuilder: (BuildContext context, int index) {
                    final User users = _controller.users[index];
                    return GestureDetector(
                      onTap: () => Get.to(() => UserDetailsView(), arguments: {
                        "id" : users.id,
                        "username" : users.name,
                        "email" : users.email,
                        "status" : users.status,
                        "dob" : users.dob,
                        "gender" : users.gender,
                        "address" : users.address,
                        "phone" : users.phone
                      }),
                      child: Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: 0,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Slidable(
                          endActionPane: ActionPane(
                            extentRatio: 0.35,
                            motion: const ScrollMotion(),
                            children: [
                              SlidableAction(
                                borderRadius: BorderRadius.circular(10),
                                spacing: 05,
                                onPressed: (context) {
                                  Get.defaultDialog(
                                    title: "Delete User",
                                    content: Text(
                                      "Are you sure delete user id ${users.id}? ",
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () {
                                          Get.back();
                                        },
                                        child: Text(
                                          "Cancel",
                                          style: TextStyle(color: Colors.red),
                                        ),
                                      ),
                                      TextButton(
                                        onPressed: () async {
                                          await _controller.deleteUser(
                                            id: users.id,
                                          );
                                          Get.back();
                                          Get.snackbar(
                                            "message",
                                            "User id = ${users.id} is deleted.",
                                          );
                                        },
                                        child: Text(
                                          "Delete",
                                          style: TextStyle(color: Colors.green),
                                        ),
                                      ),
                                    ],
                                  );
                                },
                                backgroundColor: Colors.red,
                                foregroundColor: Colors.white,
                                icon: Icons.delete,
                                label: "Delete",
                              ),
                              SlidableAction(
                                borderRadius: BorderRadius.circular(10),
                                onPressed: (context) async {
                                  print("user : " + _controller.user.toString());
                                  await _controller.getUserById(id: users.id);
                                  _userEditController.text = users.name;
                                  _emailEditController.text = users.email;
                                  _dobEditController.text = users.dob;
                                  _phoneEditController.text = users.phone;
                                  _addressEditController.text = users.address;
                                  _controller.genderEdit.value = users.gender;
                                  _controller.statusEdit.value = users.status == "1" ? true : false;
                                  Get.defaultDialog(
                                      title: "Edit User",
                                      content: Container(
                                        height: Get.height * 0.39,
                                        child: SingleChildScrollView(
                                          child: Form(
                                            key: _globalKey,
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                TextFormField(
                                                  decoration: InputDecoration(
                                                    border: OutlineInputBorder(
                                                      borderRadius: BorderRadius.circular(20),
                                                    ),
                                                    // hint: Text("username"),
                                                    hintText: "Please enter username",
                                                    label: Text("Username"),
                                                  ),
                                                  validator: (value) {
                                                    if (value == null || value.isEmpty) {
                                                      return "The username field is required.";
                                                    }
                                                  },
                                                  controller: _userEditController,
                                                ),
                                                const SizedBox(height: 10),
                                                TextFormField(
                                                  keyboardType: TextInputType.emailAddress,
                                                  decoration: InputDecoration(
                                                    border: OutlineInputBorder(
                                                      borderRadius: BorderRadius.circular(20),
                                                    ),
                                                    // hint: Text("username"),
                                                    hintText: "Please enter email",
                                                    label: Text("Email"),
                                                  ),
                                                  validator: (value) {
                                                    return _validationEmail(value!);
                                                  },
                                                  controller: _emailEditController,
                                                ),
                                                const SizedBox(height: 10),
                                                TextFormField(
                                                  readOnly: true,
                                                  onTap: () async {
                                                    _dateTime = await showDatePicker(
                                                      context: Get.context!, // or wrap with Builder widget
                                                      firstDate: DateTime(1900),
                                                      lastDate: DateTime(2050),
                                                    );
                                                    if (_dateTime != null) {
                                                      _dobEditController.text = DateFormat(
                                                        "dd-MM-yyyy",
                                                      ).format(_dateTime!);
                                                    }
                                                  },
                                                  decoration: InputDecoration(
                                                    border: OutlineInputBorder(
                                                      borderRadius: BorderRadius.circular(20),
                                                    ),
                                                    hintText: "Please enter DOb",
                                                    suffixIcon: Icon(Icons.calendar_today_rounded),
                                                  ),
                                                  validator: (value) {
                                                    if (value == null || value.isEmpty) {
                                                      return "The dob field is required.";
                                                    }
                                                    return null;
                                                  },
                                                  controller: _dobEditController,
                                                ),
                                                const SizedBox(height: 10),
                                                const Text(
                                                    "  Gender ",
                                                    textAlign: TextAlign.start,
                                                    style: TextStyle(
                                                      fontWeight: FontWeight.bold,
                                                    )),
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      child: Obx(() => RadioListTile<String>(
                                                        title: Text("Male", style: TextStyle(
                                                            fontSize: 13
                                                        ),),
                                                        value: "Male",
                                                        groupValue: _controller.genderEdit.value,
                                                        onChanged: (value) =>
                                                        _controller.genderEdit.value = value!,
                                                      ),
                                                      ),
                                                    ),
                                                    Expanded(
                                                      child: Obx( () => RadioListTile<String>(
                                                        title: Text("Female", style: TextStyle(
                                                            fontSize: 13
                                                        ),),
                                                        value: "Female",
                                                        groupValue: _controller.genderEdit.value,
                                                        onChanged: (value) =>
                                                        _controller.genderEdit.value = value!,
                                                      ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                Obx(() => CheckboxListTile(
                                                  title: Text("Status"),
                                                  onChanged: (value){
                                                    _controller.statusEdit.value = value!;
                                                  },
                                                  value: _controller.statusEdit.value,
                                                ),
                                                ),
                                                const SizedBox(height: 10),

                                                TextFormField(
                                                  keyboardType: TextInputType.phone,
                                                  decoration: InputDecoration(
                                                    border: OutlineInputBorder(
                                                      borderRadius: BorderRadius.circular(20),
                                                    ),
                                                    hintText: "Please enter phone number",
                                                    label: Text("Phone"),
                                                  ),
                                                  validator: (value) {
                                                    if (value == null || value.isEmpty) {
                                                      return "The phone field is required.";
                                                    }
                                                    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                                                      return "Phone must contain only digits.";
                                                    }
                                                    return null;
                                                  },
                                                  controller: _phoneEditController,
                                                ),
                                                const SizedBox(height: 10),

                                                TextFormField(
                                                  decoration: InputDecoration(
                                                    border: OutlineInputBorder(
                                                      borderRadius: BorderRadius.circular(20),
                                                    ),
                                                    hintText: "Please enter address",
                                                    label: Text("Address"),
                                                  ),
                                                  validator: (value) {
                                                    if (value == null || value.isEmpty) {
                                                      return "The address field is required.";
                                                    }
                                                    return null;
                                                  },
                                                  controller: _addressEditController,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: (){
                                            Get.back();
                                          },
                                          child: Text(
                                            "Cancel",
                                            style: TextStyle(
                                                color: Colors.red,
                                                fontWeight: FontWeight.bold
                                            ),
                                          ),
                                        ),
                                        TextButton(
                                          onPressed: ()async{
                                            if(_globalKey.currentState!.validate()){
                                              final String _username = _userEditController.text;
                                              final String _email = _emailEditController.text;
                                              final String _dob = _dobEditController.text;
                                              final String _gender = _controller.genderEdit.value;
                                              final bool _status = _controller.statusEdit.value;
                                              final String _phone = _phoneEditController.text;
                                              final String _address = _addressEditController.text;
                                              final int id = users.id;
                                              Map<String, dynamic> row = {
                                                "name" : _username,
                                                "email" : _email,
                                                "dob" : _dob,
                                                "gender" : _gender,
                                                "status" : _status,
                                                "phone" : _phone,
                                                "address" : _address
                                              };
                                              _controller.updateUser(id: id, row: row);
                                              Get.back();
                                              Get.snackbar("message", "Update user is successfully.");
                                              _globalKey.currentState!.reset();
                                            }
                                          },
                                          child: Text(
                                            'Update',
                                            style: TextStyle(
                                              color: Colors.green,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        )
                                      ]
                                  );
                                },
                                backgroundColor: Colors.blue,
                                foregroundColor: Colors.white,
                                icon: Icons.edit,
                                label: "Edit",
                              ),
                            ],
                          ),
                          child: ListTile(
                            leading: Text(
                              users.id.toString(),
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            title: Text(
                              "Username : ${users.name}",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text("email : " + users.email.toString()),
                          ),
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.defaultDialog(
            title: "Add User",
            content: Container(
              height: Get.height * 0.39,
              child: SingleChildScrollView(
                child: Form(
                  key: _globalKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextFormField(
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          // hint: Text("username"),
                          hintText: "Please enter username",
                          label: Text("Username"),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "The username field is required.";
                          }
                        },
                        controller: _usernameController,
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          // hint: Text("username"),
                          hintText: "Please enter email",
                          label: Text("Email"),
                        ),
                        validator: (value) {
                          return _validationEmail(value!);
                        },
                        controller: _emailController,
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        readOnly: true,
                        onTap: () async {
                          _dateTime = await showDatePicker(
                            context: context,
                            firstDate: DateTime(1900),
                            lastDate: DateTime(2050),
                          );
                          if (_dateTime != null) {
                            _dobController.text = DateFormat(
                              "dd-MM-yyyy",
                            ).format(_dateTime!);
                          }
                        },
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          hintText: "Please enter DOb",
                          suffixIcon: Icon(Icons.calendar_today_rounded),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "The dob field is required.";
                          }
                          return null;
                        },
                        controller: _dobController,
                      ),
                      const SizedBox(height: 10),
                      const Text(
                          "  Gender ",
                          textAlign: TextAlign.start,
                          style: TextStyle(
                        fontWeight: FontWeight.bold,
                      )),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Obx(() => RadioListTile<String>(
                              title: Text("Male", style: TextStyle(
                                fontSize: 13
                              ),),
                                value: "Male",
                                groupValue: _controller.gender.value,
                                onChanged: (value) =>
                                    _controller.gender.value = value!,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Obx( () => RadioListTile<String>(
                                title: Text("Female", style: TextStyle(
                                  fontSize: 13
                                ),),
                                value: "Female",
                                groupValue: _controller.gender.value,
                                onChanged: (value) =>
                                    _controller.gender.value = value!,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Obx(() => CheckboxListTile(
                          title: Text("Status"),
                          onChanged: (value){
                            _controller.status.value = value!;
                          },
                          value: _controller.status.value,
                        ),
                      ),
                      const SizedBox(height: 10),

                      TextFormField(
                        keyboardType: TextInputType.phone,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          hintText: "Please enter phone number",
                          label: Text("Phone"),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "The phone field is required.";
                          }
                          if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                            return "Phone must contain only digits.";
                          }
                          return null;
                        },
                        controller: _phoneController,
                      ),
                      const SizedBox(height: 10),

                      TextFormField(
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          hintText: "Please enter address",
                          label: Text("Address"),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "The address field is required.";
                          }
                          return null;
                        },
                        controller: _addressController,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Get.back();
                },
                child: Text(
                  "Cancel",
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              TextButton(
                onPressed: () async {
                  if (_globalKey.currentState!.validate()) {
                    final String _username = _usernameController.text;
                    final String _email = _emailController.text;
                    final String _dob = _dobController.text;
                    final String _gender = _controller.gender.value;
                    final bool _status = _controller.status.value;
                    final String _phone = _phoneController.text;
                    final String _address = _addressController.text;
                    if(_controller.gender.isEmpty){
                       Get.snackbar("Message", "The gender field is required");
                    }
                    Map<String, dynamic> row = {
                      "name": _username,
                      "email": _email,
                      "dob": _dob,
                      "gender": _gender,
                      "status": _status,
                      "phone": _phone,
                      "address": _address,
                    };
                    await _controller.createUser(row);
                    Get.back();
                    Get.snackbar("message", "Insert user is successfully.");
                    _globalKey.currentState!.reset();
                    _controller.gender.value = "Male";
                    _controller.status.value = false;
                  }
                },
                child: Text(
                  'Add',
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          );
        },
        child: Icon(Icons.add, color: Colors.white),
        backgroundColor: Colors.red,
      ),
    );
  }

  //validation email address in client side
  String? _validationEmail(String? value) {
    if (value == null || value.isEmpty) {
      return "The email field is required.";
    }

    // Basic regex for email validation
    final emailRegex = RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
    );
    if (!emailRegex.hasMatch(value)) {
      return "The field is email address.";
    }
    return null;
  }
}
