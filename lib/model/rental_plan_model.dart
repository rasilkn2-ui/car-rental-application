enum RentalPlanType { daily, weekly, monthly }

class RentalPlanModel {
  final RentalPlanType type;
  final String title;
  final String subtitle;
  final double price;

  const RentalPlanModel({
    required this.type,
    required this.title,
    required this.subtitle,
    required this.price,
  });

  String get durationLabel {
    switch (type) {
      case RentalPlanType.daily:
        return '/ day';
      case RentalPlanType.weekly:
        return '/ week';
      case RentalPlanType.monthly:
        return '/ month';
    }
  }
}