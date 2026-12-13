import 'dart:io';

class ContactModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final File? imageFile;

  ContactModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.imageFile,
  });
}