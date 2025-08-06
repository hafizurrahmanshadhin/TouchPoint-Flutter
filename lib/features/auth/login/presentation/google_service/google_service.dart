import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:tbriggs/constants/colorLog.dart';
import 'package:tbriggs/helpers/toast.dart';
import 'package:tbriggs/networks/api_acess.dart';

class GoogleAuthData {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final GoogleSignIn googleSignIn = GoogleSignIn();

  static Future<User?> signInWithGoogle(BuildContext context) async {
    try {
      await googleSignIn.signOut();

      final GoogleSignInAccount? googleSignInAccount =
          await googleSignIn.signIn();
      final GoogleSignInAuthentication googleSignInAuthentication =
          await googleSignInAccount!.authentication;

      // Create credentials using the authentication tokens
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleSignInAuthentication.accessToken,
        idToken: googleSignInAuthentication.idToken,
      );

      var authResult = await _auth.signInWithCredential(credential);

      if (authResult.user != null) {
        // You can call other methods here if needed
        // signInRXobj
        //     .getCordinateRX(googleSignInAuthentication.accessToken.toString());

        // NavigationService.navigateTo(Routes.choosePlanScreen);

        colorLog("${googleSignInAuthentication.accessToken.toString()}",
            color: "green");
        await getLoginRxObj.logIn(
          token: googleSignInAuthentication.accessToken.toString(),
        );
      }

      log("Google Sign-In Info: $authResult");
      colorLog("${googleSignInAuthentication.accessToken.toString()}",
          color: "green");
      // Return the current user
      return authResult.user;
    } catch (error) {
      // Show error in case of failure
      ToastUtil.showLongToast(error.toString());
      log("Error during sign-in: ${error.toString()}");
      return null;
    }
  }

  // Sign out the current user from both Firebase and Google
  static Future<void> signOut() async {
    await _auth.signOut();
    // log("User signed out successfully");
    await googleSignIn.signOut();
  }
}

// Function to delete the current Firebase user account
// Future<void> deleteUser() async {
//   try {
//     // Get the currently signed-in user
//     User? user = FirebaseAuth.instance.currentUser;
//     if (user != null) {
//       // Delete the user account
//       await user.delete();

//       if (kDebugMode) {
//         print("User account deleted successfully");
//       }

//       // Show a success message
//       Get.snackbar(
//           'Cuenta eliminada', 'Tu cuenta ha sido eliminada exitosamente.');

//       // Navigate to the login screen
//       // NavigationService.navigateToUntilReplacement(Routes.loginScreen);
//     } else {
//       if (kDebugMode) {
//         print("No user signed in");
//       }
//     }
//   } catch (e) {
//     if (kDebugMode) {
//       print("Error deleting user: $e");
//     }
//     // Show an error message if unable to delete the user
//     Get.snackbar('Error', 'No se pudo eliminar la cuenta: $e');
//   }
// }
