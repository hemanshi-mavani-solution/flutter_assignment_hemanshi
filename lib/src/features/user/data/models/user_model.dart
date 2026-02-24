import 'package:flutter_assignment/src/features/user/domain/entities/app_user.dart';

class UserModel extends AppUser {
  const UserModel({
    required super.id,
    required super.firstName,
    required super.lastName,
    required super.email,
    required super.phone,
    required super.image,
    required super.companyName,
    required super.officeLocation,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic> company = json['company'] as Map<String, dynamic>? ?? <String, dynamic>{};
    final Map<String, dynamic> address = json['address'] as Map<String, dynamic>? ?? <String, dynamic>{};
    final String street = address['address'] as String? ?? '';
    final String city = address['city'] as String? ?? '';
    final String state = address['state'] as String? ?? '';
    final String officeLocation = <String>[street, city, state]
        .where((String value) => value.isNotEmpty)
        .join(', ');
    return UserModel(
      id: json['id'] as int,
      firstName: json['firstName'] as String? ?? '',
      lastName: json['lastName'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      image: json['image'] as String? ?? '',
      companyName: company['name'] as String? ?? '-',
      officeLocation: officeLocation.isNotEmpty ? officeLocation : 'Not available',
    );
  }
}
