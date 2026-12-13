import 'package:real_estate_app/features/appointments/data/models/fake_appointment_model.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/appointment_card.dart';

class FakeAppointmentData {
  static List<FakeAppointmentModel> fakeAppointments = [
    FakeAppointmentModel(
      title: 'معاينة شقة مدينة نصر',
      date: '10:00 ص - 17 أغسطس',
      status: AppointmentStatus.confirmed,
      rate: 4.8,
      price: 2500000,
      description: '''. شقة فاخرة سوبر لوكس بموقع مميز في القاهرة الجديدة
 .تقع في الدور الثالث ,قريبة من جميع الخدمات
.كمبوند اللوتس ويوجد جراج خاص''',
      area: 150,
      garageCount: 1,
      bathroomCount: 2,
      bedroomCount: 3,
      address: 'القاهرة الجديدة -التجمع الخامس-حي اللوتس',
      image: 'assets/images/PHOTO1.png',
      akarName: 'شقة فاخرة في الشيخ زايد',
    ),
  ];
}
