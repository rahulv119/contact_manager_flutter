class Contact {
  final String id;
  final String firstName;
  final String lastName;
  final int phoneNo;
  final String address;
  final String email;
  final String userId;

  const Contact({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.phoneNo,
    required this.address,
    required this.email,
    required this.userId,
  });

  factory Contact.fromJson(Map<String, dynamic> json, String id) {
    return Contact(
      id: id, // Firebase key passed separately
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      phoneNo: json['phoneNo'] is int
          ? json['phoneNo'] as int
          : int.tryParse(json['phoneNo'].toString()) ?? 0,
      address: json['address'] as String,
      email: json['email'] as String,
      userId: json['userId'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'phoneNo': phoneNo,
      'address': address,
      'email': email,
      'userId': userId,
    };
  }
}