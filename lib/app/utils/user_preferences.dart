import 'package:shared_preferences/shared_preferences.dart';

class UserPref {
  Future setUserID(String userID) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var writeData = await prefs.setString("userID", userID);
    return writeData;
  }

  Future getUserID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var writeData = prefs.getString("userID");
    return writeData ?? "";
  }

  Future setUserRole(String userID) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var writeData = await prefs.setString("userRole", userID);
    return writeData;
  }

  Future getUserRole() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var writeData = prefs.getString("userRole");
    return writeData ?? "";
  }

  Future setToken(String userID) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var writeData = await prefs.setString("token", userID);
    return writeData;
  }

  Future getToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var writeData = prefs.getString("token");
    return writeData ?? "";
  }

  Future setUserEmail(String userID) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var writeData = await prefs.setString("userEmail", userID);
    return writeData;
  }

  Future getUserEmail() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var writeData = prefs.getString("userEmail");
    return writeData ?? "";
  }

  Future setUserPass(String userID) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var writeData = await prefs.setString("userPass", userID);
    return writeData;
  }

  Future getUserPass() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var writeData = prefs.getString("userPass");
    return writeData ?? "";
  }

  Future setRememberMe(bool rememberMe) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var writeData = await prefs.setBool("rememberMe", rememberMe);
    return writeData;
  }

  Future getRememberMe() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var writeData = prefs.getBool("rememberMe");
    return writeData ?? false;
  }

  Future setCustomerID(String customerID) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var writeData = await prefs.setString("customerID", customerID);
    return writeData;
  }

  Future getCustomerID() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var writeData = prefs.getString("customerID");
    return writeData;
  }

  Future deleteUserDetails() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var status = await prefs.clear();
    print('User Preferences Deleted :  $status');
    return status;
  }
}
