import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:weslley_brito/networks/api_acess.dart';
import '../../../helpers/toast.dart';

class GoogleAuthData {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final GoogleSignIn googleSignIn = GoogleSignIn();

  static Future<User?> signInWithGoogle(BuildContext context) async {
    try {

      final GoogleSignInAccount? googleSignInAccount = await googleSignIn.signIn();

      final GoogleSignInAuthentication googleSignInAuthentication =
      await googleSignInAccount!.authentication;

      // * Create a new credential
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleSignInAuthentication.accessToken,
        idToken: googleSignInAuthentication.idToken,
      );

      log('access_token is : ${credential.accessToken}');

      var authResult = await _auth.signInWithCredential(credential);
      if (authResult.user != null) {
        log('auth user not null ');
        await socialLogInApiRxObj.socialLogIn(
          token: credential.accessToken.toString(),
          provider: "google",
        );

        log('access_token is========= : ${credential.accessToken}');
        ToastUtil.showLongToast('Token get Successfully');
      }


    } catch (error) {
      ToastUtil.showLongToast(error.toString());
      log("error type cast${error.toString()}");
      return null;
    }
    return null;
  }
}