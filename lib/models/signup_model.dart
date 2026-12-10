
class SignupModel {
  final String role;
  final String fullName;
  final String email;
  final String phoneNumber;
  final String password;

  SignupModel({
    required this.role,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.password,
  });

  bool register() {
    if (fullName.isNotEmpty &&
        email.contains('@') &&
        phoneNumber.length >= 10 &&
        password.length >= 6) {
      return true;
    }

    return false;
  }
}
