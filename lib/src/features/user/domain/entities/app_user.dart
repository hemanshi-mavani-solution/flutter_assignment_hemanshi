class AppUser {
  const AppUser({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.image,
    required this.companyName,
    required this.officeLocation,
  });

  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String image;
  final String companyName;
  final String officeLocation;

  String get fullName => '$firstName $lastName';
}
