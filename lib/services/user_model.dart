class User{
  final String id;
  final String userName;
  final String password;
  final String firstName;
  final String lastName;
  final int phoneNo;
  const User({required this.id,required this.userName,required this.password,required this.firstName,required this.lastName,required this.phoneNo});
  factory User.fromJson(Map<String, dynamic> json, String id) {
    return User(
        id:id,
        userName: json['userName']??'',
        password: json['password']??'',
        firstName: json['firstName']??'',
        lastName: json['lastName']??'',
        phoneNo: json['phoneNo']??0
      );
  }
}