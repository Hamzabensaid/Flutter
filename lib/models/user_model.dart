class User {
  int? id;
  String username;
  String email;
  String password;

  User({
    this.id,
    required this.username,
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'username': username,
        'email': email,
        'password': password,
      };

  static User fromMap(Map<String, dynamic> map) => User(
        id: map['id'],
        username: map['username'],
        email: map['email'],
        password: map['password'],
      );
}
