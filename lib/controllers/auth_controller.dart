import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../database/database_helper.dart';

class AuthController extends GetxController {
  final DatabaseHelper _databaseHelper = DatabaseHelper();
  
  var isLoading = false.obs;
  var isLoggedIn = false.obs;
  var errorMessage = ''.obs;

  Future<bool> login(String username, String password) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      // Validate inputs
      if (username.isEmpty || password.isEmpty) {
        errorMessage.value = 'Please enter both username and password';
        return false;
      }

      // Validate credentials against database
      final isValid = await _databaseHelper.validateUser(username, password);
      
      if (isValid) {
        isLoggedIn.value = true;
        Get.offAllNamed('/home');
        return true;
      } else {
        errorMessage.value = 'Invalid username or password';
        return false;
      }
    } catch (e) {
      errorMessage.value = 'An error occurred. Please try again.';
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  void logout() {
    isLoggedIn.value = false;
    Get.offAllNamed('/login');
  }

  void confirmLogout() {
    Get.defaultDialog(
      title: 'Logout',
      middleText: 'Are you sure you want to logout?',
      textCancel: 'No',
      textConfirm: 'Yes',
      buttonColor: Colors.red,
      confirmTextColor: Colors.white,
      cancelTextColor: Colors.white,
      onConfirm: () {
        Get.back();
        logout();
      },
    );
  }

  void clearError() {
    errorMessage.value = '';
  }
}