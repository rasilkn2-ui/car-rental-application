class BookingSummaryModel {
  final String carId;
  final String carName;
  final String carImage;
  final double pricePerDay;

  final String startDate;
  final String endDate;
  final String startTime;
  final String endTime;

  final String deliveryLocation;
  final String returnLocation;

  final String paymentMethod;

  final double rentCharge;
  final double feeCharge;

  const BookingSummaryModel({
    required this.carId,
    required this.carName,
    required this.carImage,
    required this.pricePerDay,
    required this.startDate,
    required this.endDate,
    required this.startTime,
    required this.endTime,
    required this.deliveryLocation,
    required this.returnLocation,
    required this.paymentMethod,
    required this.rentCharge,
    required this.feeCharge,
  });

  double get total => rentCharge + feeCharge;

  BookingSummaryModel copyWith({
    String? carId,
    String? carName,
    String? carImage,
    double? pricePerDay,
    String? startDate,
    String? endDate,
    String? startTime,
    String? endTime,
    String? deliveryLocation,
    String? returnLocation,
    String? paymentMethod,
    double? rentCharge,
    double? feeCharge,
  }) {
    return BookingSummaryModel(
      carId: carId ?? this.carId,
      carName: carName ?? this.carName,
      carImage: carImage ?? this.carImage,
      pricePerDay: pricePerDay ?? this.pricePerDay,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      deliveryLocation: deliveryLocation ?? this.deliveryLocation,
      returnLocation: returnLocation ?? this.returnLocation,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      rentCharge: rentCharge ?? this.rentCharge,
      feeCharge: feeCharge ?? this.feeCharge,
    );
  }
}