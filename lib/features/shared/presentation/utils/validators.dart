class Validators {
  static String? validateText(String? value, String message){
    if(value == null || value.isEmpty){
      return message;
    }
    return null;
  }

  static String? validateEmail(String? value, String message){
    final emailRegExp = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    if((value == null || value.isEmpty) || !emailRegExp.hasMatch(value) ){
      return message;
    }
    return null;
  }

  static String? validatePassword(String? value){
    if(value == null || value.isEmpty) {
      return 'Password is required';
    }else if(value.length < 8){
      return 'Pass should not less than 8 characters';
    }
    return null;
  }
}