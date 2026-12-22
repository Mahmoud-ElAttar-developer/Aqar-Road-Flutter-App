import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class EditDetailsState {
  const EditDetailsState({
    this.areaSize,
    this.areaUnit = '',
    this.bedroomsCount,
    this.bathroomsCount,
    this.floor,
    this.finishing,
  });

  final double? areaSize;
  final String areaUnit;
  final int? bedroomsCount;
  final int? bathroomsCount;
  final int? floor;
  final FilterOptionModel? finishing;

  EditDetailsState copyWith({
    double? areaSize,
    bool clearAreaSize = false,
    String? areaUnit,
    int? bedroomsCount,
    bool clearBedroomsCount = false,
    int? bathroomsCount,
    bool clearBathroomsCount = false,
    int? floor,
    bool clearFloor = false,
    FilterOptionModel? finishing,
  }) {
    return EditDetailsState(
      areaSize: clearAreaSize ? null : areaSize ?? this.areaSize,
      areaUnit: areaUnit ?? this.areaUnit,
      bedroomsCount: clearBedroomsCount
          ? null
          : bedroomsCount ?? this.bedroomsCount,
      bathroomsCount: clearBathroomsCount
          ? null
          : bathroomsCount ?? this.bathroomsCount,
      floor: clearFloor ? null : floor ?? this.floor,
      finishing: finishing ?? this.finishing,
    );
  }
}
