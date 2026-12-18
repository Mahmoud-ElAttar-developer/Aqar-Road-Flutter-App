import 'package:real_estate_app/features/appointments/presentation/widgets/appointment_card.dart';

class FakeAppointmentModel {
  final String title;
  final String date;
  // final AppointmentStatus status;
  final double rate;
  final int price;
  final String description;
  final int area;
  final int garageCount;
  final int bathroomCount;
  final int bedroomCount;
  final String address;
  final String image;
  final String akarName;

  new({
    required this.title,
    required this.date,
    // required this.status,
    required this.rate,
    required this.price,
    required this.description,
    required this.area,
    required this.garageCount,
    required this.bathroomCount,
    required this.bedroomCount,
    required this.address,
    required this.image,
    required this.akarName,
  });
}
