import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AuthProvider extends ChangeNotifier {
  final FirebaseAuth auth = FirebaseAuth.instance;
  User? user;
  bool isLoading = false;
  String? errorMessage;

  User? get users => user;
  bool get isLoadings => isLoading;
  String? get errorMessages => errorMessage;

  AuthProvider() {
    auth.authStateChanges().listen((User? firebaseUser) {
      user = firebaseUser;
      notifyListeners();
    });
  }

  void setLoading(bool loading) {
    isLoading = loading;
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    setLoading(true);
    errorMessage = null;

    try {
      
      await auth.createUserWithEmailAndPassword(email: email, password: password);
      setLoading(false);
      return true;
    } on FirebaseAuthException catch (e) {
      errorMessage = e.message ?? 'Authentication failed';
      print('error code:${e.code}');
      print('error message:${e.message}');
      setLoading(false);
      return false;
    } catch(e){
      errorMessage='something went wrong. please try again';
      print(e);
      setLoading(false);
      return false;
    }
  }

  Future<bool>SignUp(String email, String password) async{
    setLoading(true);
    errorMessage=null;
    try{
      await auth.createUserWithEmailAndPassword(email: email, password: password);
      setLoading(false);
      return true;
    } on FirebaseAuthException catch(e){
      errorMessage=e.message??'Sign up failed';
      setLoading(false);
      return false;
    } catch(e) {
      errorMessage='something went wrong.please try again';
      setLoading(false);
      return false;
    }

  }

  Future<void> logout() async {
    await auth.signOut();
  }

  @override
  void dispose() {
    super.dispose();
  }
}
