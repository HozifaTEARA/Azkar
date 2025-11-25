class UserItem {
  String username;
  String email;
  String password;

  UserItem({
    required this.username,
    required this.email,
    required this.password,
  });
}


List<UserItem> users = [
  UserItem(
    username: "Hozifa",
    email: "hozifa@gmail.com",
    password: "123",
  ),

  UserItem(
    username: "Diaa",
    email: "diaa@gmail.com",
    password: "123",
  ),


];
