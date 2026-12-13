
class FakeMessageModel {
  final String name;
  final String property;
  final String appointment;
  final String? image;
  final bool isRead;

  const FakeMessageModel({
    required this.name,
    required this.property,
    required this.appointment,
    this.image,
    required this.isRead,
  });
}
