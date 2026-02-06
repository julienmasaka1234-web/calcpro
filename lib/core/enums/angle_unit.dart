// core/enums/angle_unit.dart
enum AngleUnit {
  degree,
  radian,
  gradian,
}

extension AngleUnitExtension on AngleUnit {
  String get symbol {
    switch (this) {
      case AngleUnit.degree:
        return '°';
      case AngleUnit.radian:
        return 'rad';
      case AngleUnit.gradian:
        return 'grad';
    }
  }
  
  String get label {
    switch (this) {
      case AngleUnit.degree:
        return 'DEG';
      case AngleUnit.radian:
        return 'RAD';
      case AngleUnit.gradian:
        return 'GRAD';
    }
  }
}