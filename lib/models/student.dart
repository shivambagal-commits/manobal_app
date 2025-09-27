class Student {
  String name;
  String college;
  String phone;
  String email;
  String imageUrl;
  String? bio;
  String? skills;

  Student({
    required this.name,
    required this.college,
    required this.phone,
    required this.email,
    required this.imageUrl,
    this.bio,
    this.skills,
  });
}