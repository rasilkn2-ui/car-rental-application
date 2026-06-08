class MyBookingModel {
  final String id;
  final String carName;
  final String imageUrl;
  final String status;
  final String startDate;
  final String endDate;
  final String startTime;
  final String deliveryLocation;
  final num totalPrice;

  MyBookingModel({
    required this.id,
    required this.carName,
    required this.imageUrl,
    required this.status,
    required this.startDate,
    required this.endDate,
    required this.startTime,
    required this.deliveryLocation,
    required this.totalPrice,
  });

  factory MyBookingModel.fromJson(Map<String, dynamic> json) {
    final car = json['cars'];

    return MyBookingModel(
      id: json['id']?.toString() ?? '',
      carName: car == null ? 'Car' : car['name'] ?? 'Car',
      imageUrl: car == null ? '' : car['image_url'] ?? '',
      status: json['booking_status'] ?? 'upcoming',
      startDate: json['start_date'] ?? '',
      endDate: json['end_date'] ?? '',
      startTime: json['start_time'] ?? '',
      deliveryLocation: json['delivery_location'] ?? 'Not added',
      totalPrice: json['total_price'] ?? 0,
    );
  }
}