
class LoginModel {
  final String usernameOrEmail;
  final String password;

  LoginModel({
    required this.usernameOrEmail,
    required this.password,
  });

  bool authenticate() {
    if (usernameOrEmail.isNotEmpty &&
        password.length >= 6) {
      return true;
    }

    return false;
  }
}
