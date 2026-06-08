class PaymentMethodModel {
  final String title;
  final String iconPath;
  final String? subtitle;

  PaymentMethodModel({
    required this.title,
    required this.iconPath,
    this.subtitle,
  });
}