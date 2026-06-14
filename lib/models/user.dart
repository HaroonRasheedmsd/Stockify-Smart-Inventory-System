// making a class here
// this model class holds the details of an application user
class User {
  // declaring an int variable
final int? id;
  // declaring a string variable
final String fullName;
  // declaring a string variable
final String email;
  // declaring a string variable
final String password;
  // declaring a string variable
final String createdAt;

  User({
    this.id,
    required this.fullName,
    required this.email,
    required this.password,
    required this.createdAt,
  });

  // converting object to map so we can save in db
Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'fullName': fullName,
      'email': email,
      'password': password,
      'createdAt': createdAt,
    };
  }

  // taking data from database and making an object
factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      fullName: map['fullName'],
      email: map['email'],
      password: map['password'],
      createdAt: map['createdAt'],
    );
  }
}
