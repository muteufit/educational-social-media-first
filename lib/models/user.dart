class UserScheme {
  String firstName;
  String lastName;
  String fullName;
  String userName;
  String password;
  String email;
  String language;
  List<String> topics;
  UserScheme(
      {this.email,
      this.userName,
      this.password,
      this.fullName,
      this.firstName,
      this.lastName,
      this.language,
      this.topics});
}
